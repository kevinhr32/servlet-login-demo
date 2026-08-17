@echo off
echo Iniciando MySQL (XAMPP)...
start "MySQL" "C:\xampp\mysql\bin\mysqld.exe" --defaults-file="C:\xampp\mysql\bin\my.ini"

timeout /t 3 /nobreak >nul

echo Iniciando Apache (XAMPP - para phpMyAdmin)...
start "Apache" "C:\xampp\apache\bin\httpd.exe"

timeout /t 2 /nobreak >nul

echo Iniciando Tomcat...
set "JAVA_HOME=C:\Users\Kevin Programador\AppData\Local\Programs\Eclipse Adoptium\jdk-21.0.11.10-hotspot"
set "CATALINA_HOME=C:\dev\apache-tomcat-9\apache-tomcat-9.0.117"
start "Tomcat" "%CATALINA_HOME%\bin\catalina.bat" run

echo.
echo Todo iniciado. Deja estas 3 ventanas abiertas mientras grabas el video.
echo   App:        http://localhost:8080/servlet-login-demo/
echo   phpMyAdmin: http://localhost/phpmyadmin
echo.
pause
