@echo off
chcp 65001 > nul
set score_fastapi=0
set score_django=0
set score_flask=0

echo ========================================
echo   МОДУЛЬ 1: ВЫБОР ФРЕЙМВОРКА БЭКЕНДА
echo ========================================
echo.

echo Вопрос 1: Какая нагрузка ожидается на REST API?
echo 1. Высокая нагрузка, много одновременных запросов (асинхронность)
echo 2. Средняя нагрузка, классический монолит с базой данных
echo 3. Небольшая нагрузка, легкий прототип или микросервис
choice /c 123 /n
if errorlevel==3 set /a score_flask+=15
if errorlevel==2 set /a score_django+=15
if errorlevel==1 set /a score_fastapi+=15
echo.

echo Вопрос 2: Нужны ли встроенная админ-панель и ORM из коробки?
echo 1. Да, нужно всё готовое для быстрого старта
echo 2. Нет, нужна только быстрая работа с JSON и автодокументация Swagger
echo 3. Нет, команда сама соберет нужные библиотеки
choice /c 123 /n
if errorlevel==3 set /a score_flask+=10
if errorlevel==2 set /a score_fastapi+=15
if errorlevel==1 set /a score_django+=15
echo.

echo Вопрос 3: Какая квалификация команды в асинхронном Python (async/await)?
echo 1. Высокая, команда уверенно пишет асинхронный код
echo 2. Средняя, привыкли к классическому синхронному Python
echo 3. Начинающие разработчики, важен минимальный порог входа
choice /c 123 /n
if errorlevel==3 set /a score_flask+=15
if errorlevel==2 set /a score_django+=10
if errorlevel==1 set /a score_fastapi+=15
echo.

echo === Результат анализа профиля проекта ===
echo Баллы: FastAPI = %score_fastapi%, Django = %score_django%, Flask = %score_flask%

set REC_TECH=Flask
if %score_django% geq %score_flask% set REC_TECH=Django
if %score_fastapi% geq %score_django% if %score_fastapi% geq %score_flask% set REC_TECH=FastAPI

echo Рекомендация для проекта: %REC_TECH%
echo.
pause
