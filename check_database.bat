@echo off
echo ===========================================
echo    JPetStore Database Status Check
echo ===========================================
echo.

cd "C:\Program Files\MySQL\MySQL Server 8.4\bin"

echo Database Tables:
mysql -u root jpetstore -e "SHOW TABLES;"
echo.

echo User Accounts (should be 0 for clean database):
mysql -u root jpetstore -e "SELECT COUNT(*) as total_users FROM account;"
echo.

echo Categories (should be 5):
mysql -u root jpetstore -e "SELECT COUNT(*) as total_categories FROM category;"
echo.

echo Login Logs (should be 0 initially):
mysql -u root jpetstore -e "SELECT COUNT(*) as total_login_logs FROM login_log;"
echo.

echo ===========================================
echo    Test Commands:
echo ===========================================
echo.
echo To check new registrations:
echo mysql -u root jpetstore -e "SELECT userid, email, firstname FROM account;"
echo.
echo To check login activity:
echo mysql -u root jpetstore -e "SELECT username, login_time FROM login_log ORDER BY login_time DESC;"
echo.
pause