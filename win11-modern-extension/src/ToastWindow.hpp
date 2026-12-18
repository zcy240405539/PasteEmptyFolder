#pragma once

#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <objidl.h>
#include <gdiplus.h>
#include <string>
#include <algorithm>
#include <cmath>

namespace PasteEmpty {

enum class ToastKind {
    Success = 0,
    Info = 1,
    Warning = 2
};

namespace detail {

inline bool IsSystemLightTheme() {
    DWORD val = 1;
    DWORD size = sizeof(val);
    HKEY hKey = nullptr;
    if (RegOpenKeyExW(
            HKEY_CURRENT_USER,
            L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
            0, KEY_READ, &hKey) == ERROR_SUCCESS) {
        RegQueryValueExW(hKey, L"AppsUseLightTheme", nullptr, nullptr, reinterpret_cast<LPBYTE>(&val), &size);
        RegCloseKey(hKey);
    }
    return val != 0;
}

inline void AddRoundedRect(Gdiplus::GraphicsPath& path, float x, float y, float w, float h, float r) {
    float d = r * 2.0f;
    path.AddArc(x, y, d, d, 180.0f, 90.0f);
    path.AddArc(x + w - d, y, d, d, 270.0f, 90.0f);
    path.AddArc(x + w - d, y + h - d, d, d, 0.0f, 90.0f);
    path.AddArc(x, y + h - d, d, d, 90.0f, 90.0f);
    path.CloseFigure();
}

struct ToastState {
    ToastKind kind = ToastKind::Success;
    std::wstring title;
    std::wstring body;
    bool lightTheme = true;
    int width = 360;
    int height = 80;
    int targetY = 0;
    int startY = 0;
    DWORD startTick = 0;
    DWORD durationMs = 2800;
    DWORD fadeInMs = 180;
    DWORD fadeOutMs = 260;
    bool closing = false;
    DWORD closeStartTick = 0;
    BYTE currentAlpha = 0;
    HBITMAP dibBitmap = nullptr;
    HDC memDC = nullptr;
    UINT dpi = 96;
};

inline void RenderToastBitmap(ToastState& st, float progress) {
    using namespace Gdiplus;
    int w = st.width;
    int h = st.height;
    float s = static_cast<float>(st.dpi) / 96.0f;

    BITMAPINFO bmi{};
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = w;
    bmi.bmiHeader.biHeight = -h; // top-down
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    if (!st.memDC) {
        HDC screenDC = GetDC(nullptr);
        st.memDC = CreateCompatibleDC(screenDC);
        ReleaseDC(nullptr, screenDC);
    }
    if (st.dibBitmap) {
        DeleteObject(st.dibBitmap);
        st.dibBitmap = nullptr;
    }
    void* bits = nullptr;
    st.dibBitmap = CreateDIBSection(st.memDC, &bmi, DIB_RGB_COLORS, &bits, nullptr, 0);
    if (!st.dibBitmap) return;
    SelectObject(st.memDC, st.dibBitmap);

    Graphics g(st.memDC);
    g.Clear(Color(0, 0, 0, 0));
    g.SetSmoothingMode(SmoothingModeAntiAlias);
    g.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);
    g.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    float pad = 4.0f * s;
    float cardX = pad;
    float cardY = pad;
    float cardW = static_cast<float>(w) - pad * 2.0f;
    float cardH = static_cast<float>(h) - pad * 2.0f;
    float radius = 12.0f * s;

    // Soft outer shadow
    for (int i = 3; i >= 1; --i) {
        float off = static_cast<float>(i) * s * 0.9f;
        GraphicsPath sp;
        AddRoundedRect(sp, cardX - off * 0.3f, cardY + off * 0.5f, cardW + off * 0.6f, cardH + off * 0.5f, radius + off * 0.3f);
        SolidBrush sb(Color(st.lightTheme ? 14 : 28, 0, 0, 0));
        g.FillPath(&sb, &sp);
    }

    // Card background
    GraphicsPath cardPath;
    AddRoundedRect(cardPath, cardX, cardY, cardW, cardH, radius);
    Color bgColor = st.lightTheme ? Color(246, 249, 249, 249) : Color(246, 44, 44, 44);
    Color borderColor = st.lightTheme ? Color(210, 218, 218, 218) : Color(200, 68, 68, 68);
    SolidBrush bgBrush(bgColor);
    g.FillPath(&bgBrush, &cardPath);

    // Accent color
    Color accentColor;
    switch (st.kind) {
        case ToastKind::Success: accentColor = Color(255, 15, 123, 15); break;   // Win11 Green
        case ToastKind::Warning: accentColor = Color(255, 196, 43, 28); break;   // Win11 Red/Warn
        default:                 accentColor = Color(255, 0, 120, 212); break;   // Win11 Accent Blue
    }

    // Icon badge
    float badgeSize = 28.0f * s;
    float badgeX = cardX + 16.0f * s;
    float badgeY = cardY + (cardH - badgeSize) * 0.5f;
    SolidBrush badgeBrush(accentColor);
    g.FillEllipse(&badgeBrush, badgeX, badgeY, badgeSize, badgeSize);

    Pen glyphPen(Color(255, 255, 255, 255), 2.2f * s);
    glyphPen.SetStartCap(LineCapRound);
    glyphPen.SetEndCap(LineCapRound);
    glyphPen.SetLineJoin(LineJoinRound);
    float cx = badgeX + badgeSize * 0.5f;
    float cy = badgeY + badgeSize * 0.5f;

    if (st.kind == ToastKind::Success) {
        PointF pts[3] = {
            PointF(cx - 5.5f * s, cy + 0.5f * s),
            PointF(cx - 1.5f * s, cy + 4.5f * s),
            PointF(cx + 6.0f * s, cy - 4.5f * s)
        };
        g.DrawLines(&glyphPen, pts, 3);
    } else if (st.kind == ToastKind::Warning) {
        g.DrawLine(&glyphPen, cx, cy - 6.0f * s, cx, cy + 1.5f * s);
        SolidBrush dotBrush(Color(255, 255, 255, 255));
        g.FillEllipse(&dotBrush, cx - 1.4f * s, cy + 4.2f * s, 2.8f * s, 2.8f * s);
    } else {
        SolidBrush dotBrush(Color(255, 255, 255, 255));
        g.FillEllipse(&dotBrush, cx - 1.4f * s, cy - 6.2f * s, 2.8f * s, 2.8f * s);
        g.DrawLine(&glyphPen, cx, cy - 1.2f * s, cx, cy + 5.6f * s);
    }

    // Text
    float textX = badgeX + badgeSize + 14.0f * s;
    float textW = cardX + cardW - textX - 16.0f * s;

    FontFamily famSegoe(L"Segoe UI");
    const FontFamily* useFamily = famSegoe.IsAvailable() ? &famSegoe : FontFamily::GenericSansSerif();
    Font titleFont(useFamily, 9.8f, FontStyleBold, UnitPoint);
    Font bodyFont(useFamily, 9.0f, FontStyleRegular, UnitPoint);

    Color titleColor = st.lightTheme ? Color(255, 24, 24, 24) : Color(255, 255, 255, 255);
    Color bodyColor = st.lightTheme ? Color(255, 92, 92, 92) : Color(255, 200, 200, 200);
    SolidBrush titleBrush(titleColor);
    SolidBrush bodyBrush(bodyColor);

    StringFormat sf;
    sf.SetTrimming(StringTrimmingEllipsisCharacter);
    sf.SetFormatFlags(StringFormatFlagsLineLimit);

    RectF titleRect(textX, cardY + 13.0f * s, textW, 20.0f * s);
    g.DrawString(st.title.c_str(), -1, &titleFont, titleRect, &sf, &titleBrush);

    RectF bodyRect(textX, cardY + 34.0f * s, textW, cardH - 46.0f * s);
    g.DrawString(st.body.c_str(), -1, &bodyFont, bodyRect, &sf, &bodyBrush);

    // Subtle clipped bottom progress line
    if (progress > 0.0f && progress < 1.0f) {
        GraphicsState gs = g.Save();
        g.SetClip(&cardPath);
        float barH = 2.6f * s;
        float barW = cardW * (1.0f - progress);
        SolidBrush barBrush(Color(190, accentColor.GetR(), accentColor.GetG(), accentColor.GetB()));
        g.FillRectangle(&barBrush, cardX, cardY + cardH - barH, barW, barH);
        g.Restore(gs);
    }

    // Crisp outer border
    Pen borderPen(borderColor, 1.0f);
    g.DrawPath(&borderPen, &cardPath);
}

inline void ApplyLayeredFrame(HWND hwnd, ToastState& st, int x, int y, BYTE alpha) {
    POINT ptDst{ x, y };
    SIZE sz{ st.width, st.height };
    POINT ptSrc{ 0, 0 };
    BLENDFUNCTION bf{};
    bf.BlendOp = AC_SRC_OVER;
    bf.SourceConstantAlpha = alpha;
    bf.AlphaFormat = AC_SRC_ALPHA;
    UpdateLayeredWindow(hwnd, nullptr, &ptDst, &sz, st.memDC, &ptSrc, 0, &bf, ULW_ALPHA);
}

inline LRESULT CALLBACK ToastWndProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    ToastState* st = reinterpret_cast<ToastState*>(GetWindowLongPtrW(hwnd, GWLP_USERDATA));
    switch (msg) {
        case WM_NCCREATE: {
            auto* cs = reinterpret_cast<CREATESTRUCTW*>(lp);
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, reinterpret_cast<LONG_PTR>(cs->lpCreateParams));
            return TRUE;
        }
        case WM_LBUTTONDOWN:
        case WM_RBUTTONDOWN:
            if (st && !st->closing) {
                st->closing = true;
                st->closeStartTick = GetTickCount();
            }
            return 0;
        case WM_TIMER:
            if (st) {
                DWORD now = GetTickCount();
                DWORD elapsed = now - st->startTick;
                RECT wr{};
                GetWindowRect(hwnd, &wr);
                int x = wr.left;

                float alphaF = 1.0f;
                int y = st->targetY;
                float prog = 0.0f;

                if (st->closing) {
                    DWORD ce = now - st->closeStartTick;
                    if (ce >= st->fadeOutMs) {
                        KillTimer(hwnd, 1);
                        DestroyWindow(hwnd);
                        return 0;
                    }
                    alphaF = 1.0f - static_cast<float>(ce) / static_cast<float>(st->fadeOutMs);
                    y = st->targetY + static_cast<int>(10.0f * (1.0f - alphaF));
                    prog = 1.0f;
                } else if (elapsed < st->fadeInMs) {
                    float t = static_cast<float>(elapsed) / static_cast<float>(st->fadeInMs);
                    float ease = 1.0f - (1.0f - t) * (1.0f - t) * (1.0f - t);
                    alphaF = ease;
                    y = st->startY + static_cast<int>(static_cast<float>(st->targetY - st->startY) * ease);
                    prog = 0.0f;
                } else if (elapsed < st->fadeInMs + st->durationMs) {
                    alphaF = 1.0f;
                    y = st->targetY;
                    prog = static_cast<float>(elapsed - st->fadeInMs) / static_cast<float>(st->durationMs);
                } else {
                    st->closing = true;
                    st->closeStartTick = now;
                    prog = 1.0f;
                }

                RenderToastBitmap(*st, prog);
                BYTE alpha = static_cast<BYTE>((std::max)(0.0f, (std::min)(255.0f, alphaF * 255.0f)));
                ApplyLayeredFrame(hwnd, *st, x, y, alpha);
            }
            return 0;
        case WM_DESTROY:
            PostQuitMessage(0);
            return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

} // namespace detail

inline void ShowToastNow(ToastKind kind, const std::wstring& title, const std::wstring& body) {
    Gdiplus::GdiplusStartupInput gsi;
    ULONG_PTR token = 0;
    if (Gdiplus::GdiplusStartup(&token, &gsi, nullptr) != Gdiplus::Ok) {
        return;
    }

    detail::ToastState st;
    st.kind = kind;
    st.title = title;
    st.body = body;
    st.lightTheme = detail::IsSystemLightTheme();

    // Scale with primary monitor DPI (96 baseline)
    HDC screenDC = GetDC(nullptr);
    st.dpi = static_cast<UINT>(GetDeviceCaps(screenDC, LOGPIXELSX));
    ReleaseDC(nullptr, screenDC);
    float s = static_cast<float>(st.dpi) / 96.0f;

    // Count lines in body for dynamic height
    int lineCount = 1;
    for (wchar_t ch : body) {
        if (ch == L'\n') lineCount++;
    }
    lineCount = (std::min)(lineCount, 3);

    st.width = static_cast<int>(360.0f * s);
    st.height = static_cast<int>((lineCount >= 2 ? 96.0f : 78.0f) * s);

    RECT work{};
    SystemParametersInfoW(SPI_GETWORKAREA, 0, &work, 0);
    int margin = static_cast<int>(16.0f * s);
    int x = work.right - st.width - margin;
    st.targetY = work.bottom - st.height - margin;
    st.startY = st.targetY + static_cast<int>(18.0f * s);

    const wchar_t* clsName = L"PasteEmptyFolderFluentToast";
    HINSTANCE hInst = GetModuleHandleW(nullptr);
    WNDCLASSEXW wc{};
    wc.cbSize = sizeof(wc);
    wc.lpfnWndProc = detail::ToastWndProc;
    wc.hInstance = hInst;
    wc.hCursor = LoadCursorW(nullptr, IDC_ARROW);
    wc.lpszClassName = clsName;
    RegisterClassExW(&wc);

    HWND hwnd = CreateWindowExW(
        WS_EX_LAYERED | WS_EX_TOPMOST | WS_EX_TOOLWINDOW | WS_EX_NOACTIVATE,
        clsName,
        L"",
        WS_POPUP,
        x, st.startY, st.width, st.height,
        nullptr, nullptr, hInst, &st
    );

    if (hwnd) {
        st.startTick = GetTickCount();
        detail::RenderToastBitmap(st, 0.0f);
        detail::ApplyLayeredFrame(hwnd, st, x, st.startY, 0);
        ShowWindow(hwnd, SW_SHOWNOACTIVATE);
        SetTimer(hwnd, 1, 16, nullptr);

        MSG msg;
        while (GetMessageW(&msg, nullptr, 0, 0) > 0) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }

    if (st.dibBitmap) DeleteObject(st.dibBitmap);
    if (st.memDC) DeleteDC(st.memDC);
    Gdiplus::GdiplusShutdown(token);
}

} // namespace PasteEmpty
