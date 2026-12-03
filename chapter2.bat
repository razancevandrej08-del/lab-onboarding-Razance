@echo off
chcp 65001 > nul
set correct=0
set points=0
set total=3

echo ========================================
echo   МОДУЛЬ 2: ИНСПЕКЦИЯ КОДА БЭКЕНДА
echo ========================================
echo.

echo Фрагмент 1 (маршрут FastAPI):
echo 10: @app.get("/users/{user_id}")
echo 11: async def get_user(user_id: int):
echo 12:     user = await db.fetch_user(user_id)
echo 13:     return user
echo 14:     await db.log_request(user_id)
echo.
echo Какой дефект здесь скрыт?
echo 1. Утечка ресурса
echo 2. Недостижимый код после return
echo 3. Магическое число
choice /c 123 /n
if errorlevel==3 goto q1_wrong3
if errorlevel==2 goto q1_ok
goto q1_wrong1

:q1_ok
echo Верно! +10 очков. Строка 14 никогда не выполнится.
set /a correct+=1
set /a points+=10
goto q2

:q1_wrong1
echo Неверно! -5 очков. Правильный ответ: 2.
set /a points-=5
goto q2

:q1_wrong3
echo Неверно! -5 очков. Правильный ответ: 2.
set /a points-=5
goto q2

:q2
echo.
echo Фрагмент 2 (обработчик Django):
echo 20: def calculate_discount(order_sum):
echo 21:     if order_sum ^> 5000:
echo 22:         return order_sum * 0.85
echo 23:     return order_sum
echo.
echo Какой дефект здесь скрыт?
echo 1. Магические числа 5000 и 0.85
echo 2. Неинициализированная переменная
echo 3. Мёртвое присваивание
choice /c 123 /n
if errorlevel==3 goto q2_wrong
if errorlevel==2 goto q2_wrong
goto q2_ok

:q2_ok
echo Верно! +10 очков. Порог и коэффициент скидки нужно вынести в константы.
set /a correct+=1
set /a points+=10
goto q3

:q2_wrong
echo Неверно! -5 очков. Правильный ответ: 1.
set /a points-=5
goto q3

:q3
echo.
echo Фрагмент 3 (обработчик Flask API):
echo 30: @app.route("/pay", methods=["POST"])
echo 31: def process_payment():
echo 32:     payload = request.get_json()
echo 33:     charge_card(payload["card"], payload["amount"])
echo 34:     return {"status": "ok"}
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок
echo 2. Мёртвое присваивание
echo 3. Недостижимый код
choice /c 123 /n
if errorlevel==3 goto q3_wrong
if errorlevel==2 goto q3_wrong
goto q3_ok

:q3_ok
echo Верно! +10 очков. Нет проверки ключей JSON и try/except при оплате.
set /a correct+=1
set /a points+=10
goto result

:q3_wrong
echo Неверно! -5 очков. Правильный ответ: 1.
set /a points-=5
goto result

:result
echo.
echo === Итоговый отчёт ревью ===
echo Правильных ответов: %correct% из %total%
echo Набрано очков: %points%
set /a percentage=correct*100/total
echo Точность: %percentage%%%

set REV_LEVEL=Junior Reviewer
if %percentage% geq 50 set REV_LEVEL=Middle Reviewer
if %percentage% geq 80 set REV_LEVEL=Senior Reviewer

echo Ваш уровень: %REV_LEVEL%
echo.
pause
