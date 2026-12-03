@echo off
chcp 65001 > nul
cd /d "%~dp0"
set REC_TECH=Не определено
set REV_LEVEL=Не определено
set WSM_WINNER=Не определено

:menu
cls
echo ================================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo   Вариант 6: Выбор фреймворка для бэкенда
echo ================================================
echo.
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
choice /c 12345 /n /m "Ваш выбор (1-5): "

if errorlevel 5 exit
if errorlevel 4 goto run_all
if errorlevel 3 (
    call "%~dp0chapter3.bat"
    goto menu
)
if errorlevel 2 (
    call "%~dp0chapter2.bat"
    goto menu
)
if errorlevel 1 (
    call "%~dp0chapter1.bat"
    goto menu
)
goto menu

:run_all
cls
call "%~dp0chapter1.bat"
cls
call "%~dp0chapter2.bat"
cls
call "%~dp0chapter3.bat"
cls
echo ================================================
echo   ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ
echo ================================================
echo Все модули успешно пройдены.
echo.
echo Модуль 1 - Выбор технологии: %REC_TECH%
echo Модуль 2 - Уровень ревьюера: %REV_LEVEL%
echo Модуль 3 - Победитель WSM:    %WSM_WINNER%
echo.
echo ================================================ > "%~dp0report.txt"
echo ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ МОДЕЛИРОВАНИЯ ПО >> "%~dp0report.txt"
echo Вариант 6: Выбор фреймворка для бэкенда >> "%~dp0report.txt"
echo ================================================ >> "%~dp0report.txt"
echo Дата формирования: %DATE% %TIME% >> "%~dp0report.txt"
echo Модуль 1 - Рекомендация по технологии: %REC_TECH% >> "%~dp0report.txt"
echo Модуль 2 - Уровень ревьюера:           %REV_LEVEL% >> "%~dp0report.txt"
echo Модуль 3 - Победитель анализа WSM:      %WSM_WINNER% >> "%~dp0report.txt"
echo Результаты сохранены в файл report.txt
echo.
pause
goto menu
