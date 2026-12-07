; Purple palette for the separate StatMonitor editor and Planter Timers.
; These processes cannot use the main macro's GUI callbacks.
BHST_Apply(gui) {
    global BHST_controls, BHST_buttonOwners
    if !IsSet(BHST_controls) {
        BHST_controls := Map(), BHST_buttonOwners := Map()
        OnMessage(0x138, BHST_Color)
        OnMessage(0x133, BHST_Color)
        OnMessage(0x135, BHST_Color)
        OnMessage(0x2B, BHST_DrawButton)
    }
    gui.BackColor := "15101E"
    darkTitle := Buffer(4, 0), NumPut("int", 1, darkTitle)
    try DllCall("dwmapi\DwmSetWindowAttribute", "ptr", gui.Hwnd, "uint", 20, "ptr", darkTitle.Ptr, "uint", 4)
    for hwnd, ctrl in gui {
        BHST_controls[hwnd] := gui.Hwnd
        if (ctrl.Type = "CheckBox" || ctrl.Type = "Radio" || ctrl.Type = "GroupBox")
            try DllCall("uxtheme\SetWindowTheme", "ptr", hwnd, "str", "", "str", "")
        else if (ctrl.Type = "Button")
            BHST_StyleButton(ctrl, gui.Hwnd)
    }
    DllCall("RedrawWindow", "ptr", gui.Hwnd, "ptr", 0, "ptr", 0, "uint", 0x185)
}

BHST_Color(wParam, lParam, msg, owner) {
    global BHST_controls
    static brush := DllCall("gdi32\CreateSolidBrush", "uint", 0x001E1015, "ptr")
    if !IsSet(BHST_controls) || !BHST_controls.Has(lParam)
        return
    if DllCall("GetAncestor", "ptr", lParam, "uint", 2, "ptr") != BHST_controls[lParam]
        return
    DllCall("gdi32\SetTextColor", "ptr", wParam, "uint", 0x00FFEDF5)
    DllCall("gdi32\SetBkColor", "ptr", wParam, "uint", 0x001E1015)
    return brush
}

BHST_StyleButton(ctrl, owner) {
    global BHST_buttonOwners
    hwnd := ctrl.Hwnd
    style := DllCall("GetWindowLongW", "ptr", hwnd, "int", -16, "int")
    kind := style & 0xF
    if ((kind != 0 && kind != 1) || (style & 0xC0))
        return
    BHST_buttonOwners[hwnd] := owner
    DllCall("SetWindowLongW", "ptr", hwnd, "int", -16, "int", (style & ~0xF) | 0xB)
    DllCall("SetWindowPos", "ptr", hwnd, "ptr", 0, "int", 0, "int", 0, "int", 0, "int", 0, "uint", 0x37)
}

BHST_DrawButton(wParam, lParam, msg, owner) {
    global BHST_buttonOwners
    if !IsSet(BHST_buttonOwners) || !lParam
        return
    buttonOffset := A_PtrSize = 8 ? 24 : 20
    dcOffset := A_PtrSize = 8 ? 32 : 24
    rectOffset := A_PtrSize = 8 ? 40 : 28
    button := NumGet(lParam, buttonOffset, "ptr")
    if !BHST_buttonOwners.Has(button) || BHST_buttonOwners[button] != DllCall("GetAncestor", "ptr", owner, "uint", 2, "ptr")
        return
    dc := NumGet(lParam, dcOffset, "ptr")
    state := NumGet(lParam, 16, "uint")
    left := NumGet(lParam, rectOffset, "int"), top := NumGet(lParam, rectOffset + 4, "int")
    right := NumGet(lParam, rectOffset + 8, "int"), bottom := NumGet(lParam, rectOffset + 12, "int")
    fill := (state & 4) ? 0x00352C3D : (state & 1) ? 0x007D468F : 0x00613D77
    border := (state & 4) ? 0x004C4257 : 0x00D195BA
    brush := DllCall("gdi32\CreateSolidBrush", "uint", fill, "ptr")
    pen := DllCall("gdi32\CreatePen", "int", 0, "int", 1, "uint", border, "ptr")
    oldBrush := DllCall("gdi32\SelectObject", "ptr", dc, "ptr", brush, "ptr")
    oldPen := DllCall("gdi32\SelectObject", "ptr", dc, "ptr", pen, "ptr")
    DllCall("gdi32\RoundRect", "ptr", dc, "int", left, "int", top, "int", right, "int", bottom, "int", 8, "int", 8)
    DllCall("gdi32\SelectObject", "ptr", dc, "ptr", oldBrush)
    DllCall("gdi32\SelectObject", "ptr", dc, "ptr", oldPen)
    DllCall("gdi32\DeleteObject", "ptr", brush), DllCall("gdi32\DeleteObject", "ptr", pen)
    DllCall("gdi32\SetBkMode", "ptr", dc, "int", 1)
    DllCall("gdi32\SetTextColor", "ptr", dc, "uint", (state & 4) ? 0x009C91A3 : 0x00FFF2F8)
    count := DllCall("GetWindowTextLengthW", "ptr", button, "int")
    text := Buffer((count + 1) * 2, 0)
    DllCall("GetWindowTextW", "ptr", button, "ptr", text.Ptr, "int", count + 1)
    rect := Buffer(16, 0)
    NumPut("int", left + 2, rect, 0), NumPut("int", top + 1, rect, 4)
    NumPut("int", right - 2, rect, 8), NumPut("int", bottom - 1, rect, 12)
    DllCall("DrawTextW", "ptr", dc, "ptr", text.Ptr, "int", -1, "ptr", rect.Ptr, "uint", 0x8025)
    if (state & 0x10)
        DllCall("DrawFocusRect", "ptr", dc, "ptr", rect.Ptr)
    return 1
}

