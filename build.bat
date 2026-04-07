@echo off
echo Compiling KnapsackServlet.java and dependencies...

:: Assuming you have CATALINA_HOME set or Tomcat installed, you need servlet-api.jar
:: If not set, please change the path below to your Tomcat's lib/servlet-api.jar
set SERVLET_JAR="C:\apache-tomcat\lib\servlet-api.jar"

if exist %SERVLET_JAR% (
    javac -cp %SERVLET_JAR% -d WEB-INF/classes WEB-INF/classes/com/knapsack/*.java
    echo Compilation successful!
) else (
    echo [ERROR] servlet-api.jar not found at %SERVLET_JAR%.
    echo Please open build.bat and change the SERVLET_JAR path to your Tomcat installation folder.
)
pause
