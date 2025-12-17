#Requires AutoHotkey v1.1.0+
;==============================================================
; GuidStringGet — Convert a GUID structure to a "{...}" string via StringFromGUID2
;
; GitHub: https://github.com/SevenKeyboard/guid-string-get
; Author: SevenKeyboard Ltd. (2025)
; License: The Unlicense
;==============================================================
class VersionManager_guidStringGet
{
    static _ := VersionManager_guidStringGet._init()
    _init()    {
        global
        GUIDSTRINGGET_VERSION := "1.0.0"
    }
}
guidStringGet(guid, default:="{00000000-0000-0000-0000-000000000000}")    {
    varSetCapacity(lpsz,(cchMax:=38+1)*2,0)
    return (length:=dllCall("Ole32.dll\StringFromGUID2", "Ptr",&guid, "Ptr",&lpsz, "Int",cchMax, "Int"))
        ?strGet(&lpsz,length,"UTF-16")
        :default
}