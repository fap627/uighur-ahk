#Requires AutoHotkey v2.0
; Задаем правильную кодировку для корректного отображения букв
FileEncoding("UTF-8")

#UseHook
#SingleInstance Force

; --- Автоматический уход в "паузу" при старте ---
Suspend(true)

#SuspendExempt true

; Ctrl + 1 — Включить уйгурские буквы
^1::
{
    Suspend(false)
    SoundBeep(750, 100)
}

; Ctrl + 2 — Выключить (чистый русский язык)
^2::
{
    Suspend(true)
    SoundBeep(500, 100)
}

; Alt + D — Вставить дату
!d::
{
    CurrentDate := FormatTime(, "dd.MM.yyyy")
    SendInput(CurrentDate)
}

#SuspendExempt false

; --- Хотстринги (работают, когда нажмете Ctrl+1) ---
:*:аа::ә
:*:оо::ө
:*:уу::ү
:*:жж::җ
:*:нн::ң
:*:хх::х
:*:кк::қ
:*:гг::ғ
:*:чч::ч