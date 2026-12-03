@echo off
chcp 65001 > nul

:weights
echo ========================================
echo   МОДУЛЬ 3: СРАВНИТЕЛЬНЫЙ АНАЛИЗ (WSM)
echo ========================================
echo.
echo Назначьте веса критериям (сумма должна быть 100):
set w1=0
set w2=0
set w3=0
set /p w1="Вес критерия 1 (Производительность и RPS): "
set /p w2="Вес критерия 2 (Готовый функционал из коробки): "
set /p w3="Вес критерия 3 (Простота разработки): "
set /a total_weight=w1+w2+w3

if %total_weight% neq 100 (
    echo Ошибка: сумма весов равна %total_weight%, а должна быть 100! Попробуйте снова.
    echo.
    goto weights
)

echo.
echo Оцените фреймворки по шкале от 1 до 5 (нажмите клавишу 1-5):
echo --- FastAPI ---
<nul set /p="FastAPI - Производительность (1-5): "
choice /c 12345 /n
set fa_1=%errorlevel%
echo %fa_1%

<nul set /p="FastAPI - Функционал из коробки (1-5): "
choice /c 12345 /n
set fa_2=%errorlevel%
echo %fa_2%

<nul set /p="FastAPI - Простота разработки (1-5): "
choice /c 12345 /n
set fa_3=%errorlevel%
echo %fa_3%

echo --- Django ---
<nul set /p="Django - Производительность (1-5): "
choice /c 12345 /n
set dj_1=%errorlevel%
echo %dj_1%

<nul set /p="Django - Функционал из коробки (1-5): "
choice /c 12345 /n
set dj_2=%errorlevel%
echo %dj_2%

<nul set /p="Django - Простота разработки (1-5): "
choice /c 12345 /n
set dj_3=%errorlevel%
echo %dj_3%

echo --- Flask ---
<nul set /p="Flask - Производительность (1-5): "
choice /c 12345 /n
set fl_1=%errorlevel%
echo %fl_1%

<nul set /p="Flask - Функционал из коробки (1-5): "
choice /c 12345 /n
set fl_2=%errorlevel%
echo %fl_2%

<nul set /p="Flask - Простота разработки (1-5): "
choice /c 12345 /n
set fl_3=%errorlevel%
echo %fl_3%

set /a score_fa=fa_1*w1+fa_2*w2+fa_3*w3
set /a score_dj=dj_1*w1+dj_2*w2+dj_3*w3
set /a score_fl=fl_1*w1+fl_2*w2+fl_3*w3

echo.
echo === Матрица решений ===
echo Критерий                 ^| Вес ^| FastAPI ^| Django ^| Flask
echo ---------------------------------------------------------
echo Производительность       ^| %w1%  ^| %fa_1%       ^| %dj_1%      ^| %fl_1%
echo Функционал из коробки    ^| %w2%  ^| %fa_2%       ^| %dj_2%      ^| %fl_2%
echo Простота разработки      ^| %w3%  ^| %fa_3%       ^| %dj_3%      ^| %fl_3%
echo ---------------------------------------------------------
echo ИТОГО (взвешенный балл)  ^| 100 ^| %score_fa%     ^| %score_dj%    ^| %score_fl%
echo.

set WSM_WINNER=Flask
if %score_dj% geq %score_fl% set WSM_WINNER=Django
if %score_fa% geq %score_dj% if %score_fa% geq %score_fl% set WSM_WINNER=FastAPI

echo Победитель сравнительного анализа: %WSM_WINNER%
echo.
pause