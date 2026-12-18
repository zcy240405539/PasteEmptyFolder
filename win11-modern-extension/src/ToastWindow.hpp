#pragma once

#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <objidl.h>
#include <gdiplus.h>
#include <dwmapi.h>
#include <string>
#include <algorithm>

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

struct ToastState {
    ToastKind kind = ToastKind::Success;
    std::wstring title;
    std::wstring body;
    bool lightTheme = true;
    int width = 360;
    int height = 76;
    int targetY = 0;
    int startY = 0;
    DWORD startTick = 0;
    DWORD durationMs = 2800;
    DWORD fadeInMs = 180;
    DWORD fadeOutMs = 260;
    bool closing = false;
    DWORD closeStartTick = 0;
    float progress = 0.0f;
    UINT dpi = 96;
};

inline void PaintToast(HWND hwnd, HDC hdc, const ToastState& st) {
    using namespace Gdiplus;
    RECT rc{};
    GetClientRect(hwnd, &rc);
    int w = rc.right - rc.left;
    int h = rc.bottom - rc.top;
    float s = static_cast<float>(st.dpi) / 96.0f;

    Graphics g(hdc);
    g.SetSmoothingMode(SmoothingModeAntiAlias);
    g.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    Color bgColor = st.lightTheme ? Color(255, 249, 249, 249) : Color(255, 44, 44, 44);
    Color borderColor = st.lightTheme ? Color(255, 220, 220, 220) : Color(255, 68, 68, 68);
    Color titleColor = st.lightTheme ? Color(255, 24, 24, 24) : Color(255, 255, 255, 255);
    Color bodyColor = st.lightTheme ? Color(255, 92, 92, 92) : Color(255, 200, 200, 200);

    SolidBrush bgBrush(bgColor);
    g.FillRectangle(&bgBrush, 0, 0, w, h);

    Color accentColor;
    switch (st.kind) {
        case ToastKind::Success: accentColor = Color(255, 15, 123, 15); break;
        case ToastKind::Warning: accentColor = Color(255, 196, 43, 28); break;
        default:                 accentColor = Color(255, 0, 120, 212); break;
    }

    // Accent status badge
    float badgeSize = 28.0f * s;
    float badgeX = 16.0f * s;
    float badgeY = (static_cast<float>(h) - badgeSize) * 0.5f;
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

    // Typography
    float textX = badgeX + badgeSize + 14.0f * s;
    float textW = static_cast<float>(w) - textX - 16.0f * s;
    FontFamily famSegoe(L"Segoe UI");
    const FontFamily* useFamily = famSegoe.IsAvailable() ? &famSegoe : FontFamily::GenericSansSerif();
    Font titleFont(useFamily, 9.8f, FontStyleBold, UnitPoint);
    Font bodyFont(useFamily, 9.0f, FontStyleRegular, UnitPoint);

    SolidBrush titleBrush(titleColor);
    SolidBrush bodyBrush(bodyColor);
    StringFormat sf;
    sf.SetTrimming(StringTrimmingEllipsisCharacter);
    sf.SetFormatFlags(StringFormatFlagsLineLimit);

    RectF titleRect(textX, 12.0f * s, textW, 20.0f * s);
    g.DrawString(st.title.c_str(), -1, &titleFont, titleRect, &sf, &titleBrush);

    RectF bodyRect(textX, 34.0f * s, textW, static_cast<float>(h) - 44.0f * s);
    g.DrawString(st.body.c_str(), -1, &bodyFont, bodyRect, &sf, &bodyBrush);

    // Bottom progress line
    float barH = 3.0f * s;
    float barW = static_cast<float>(w) * (1.0f - (std::max)(0.0f, (std::min)(1.0f, st.progress)));
    if (barW > 0.0f) {
        SolidBrush barBrush(Color(200, accentColor.GetR(), accentColor.GetG(), accentColor.GetB()));
        g.FillRectangle(&barBrush, 0.0f, static_cast<float>(h) - barH, barW, barH);
    }

    Pen borderPen(borderColor, 1.0f);
    g.DrawRectangle(&borderPen, 0, 0, w - 1, h - 1);
}

inline LRESULT CALLBACK ToastWndProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    ToastState* st = reinterpret_cast<ToastState*>(GetWindowLongPtrW(hwnd, GWLP_USERDATA));
    switch (msg) {
        case WM_NCCREATE: {
            auto* cs = reinterpret_cast<CREATESTRUCTW*>(lp);
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, reinterpret_cast<LONG_PTR>(cs->lpCreateParams));
            return TRUE;
        }
        case WM_ERASEBKGND:
            return 1;
        case WM_PAINT: {
            PAINTSTRUCT ps{};
            HDC hdc = BeginPaint(hwnd, &ps);
            if (st) PaintToast(hwnd, hdc, *st);
            EndPaint(hwnd, &ps);
            return 0;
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

                if (st->closing) {
                    DWORD ce = now - st->closeStartTick;
                    if (ce >= st->fadeOutMs) {
                        KillTimer(hwnd, 1);
                        DestroyWindow(hwnd);
                        return 0;
                    }
                    alphaF = 1.0f - static_cast<float>(ce) / static_cast<float>(st->fadeOutMs);
                    y = st->targetY + static_cast<int>(10.0f * (1.0f - alphaF));
                    st->progress = 1.0f;
                } else if (elapsed < st->fadeInMs) {
                    float t = static_cast<float>(elapsed) / static_cast<float>(st->fadeInMs);
                    float ease = 1.0f - (1.0f - t) * (1.0f - t) * (1.0f - t);
                    alphaF = ease;
                    y = st->startY + static_cast<int>(static_cast<float>(st->targetY - st->startY) * ease);
                    st->progress = 0.0f;
                } else if (elapsed < st->fadeInMs + st->durationMs) {
                    alphaF = 1.0f;
                    y = st->targetY;
                    st->progress = static_cast<float>(elapsed - st->fadeInMs) / static_cast<float>(st->durationMs);
                } else {
                    st->closing = true;
                    st->closeStartTick = now;
                    st->progress = 1.0f;
                }

                BYTE alpha = static_cast<BYTE>((std::max)(0.0f, (std::min)(255.0f, alphaF * 245.0f)));
                SetLayeredWindowAttributes(hwnd, 0, alpha, LWA_ALPHA);
                SetWindowPos(hwnd, HWND_TOPMOST, x, y, 0, 0, SWP_NOSIZE | SWP_NOACTIVATE);
                InvalidateRect(hwnd, nullptr, FALSE);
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

    HDC screenDC = GetDC(nullptr);
    st.dpi = static_cast<UINT>(GetDeviceCaps(screenDC, LOGPIXELSX));
    ReleaseDC(nullptr, screenDC);
    float s = static_cast<float>(st.dpi) / 96.0f;

    int lineCount = 1;
    for (wchar_t ch : body) {
        if (ch == L'\n') lineCount++;
    }
    lineCount = (std::min)(lineCount, 3);

    st.width = static_cast<int>(356.0f * s);
    st.height = static_cast<int>((lineCount >= 2 ? 90.0f : 74.0f) * s);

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
        // Apply native Windows 11 rounded corners and drop shadow (DWMWA_WINDOW_CORNER_PREFERENCE = 33)
        DWORD cornerPref = 2; // DWMWCP_ROUND
        DwmSetWindowAttribute(hwnd, 33, &cornerPref, sizeof(cornerPref));
        COLORREF borderCol = st.lightTheme ? RGB(220, 220, 220) : RGB(68, 68, 68);
        DwmSetWindowAttribute(hwnd, 34, &borderCol, sizeof(borderCol));

        st.startTick = GetTickCount();
        SetLayeredWindowAttributes(hwnd, 0, 0, LWA_ALPHA);
        ShowWindow(hwnd, SW_SHOWNOACTIVATE);
        SetTimer(hwnd, 1, 20, nullptr);

        MSG msg;
        while (GetMessageW(&msg, nullptr, 0, 0) > 0) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }

    Gdiplus::GdiplusShutdown(token);
}

} // namespace PasteEmpty
