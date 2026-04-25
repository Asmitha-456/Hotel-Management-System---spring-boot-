@REM Maven Wrapper Script for Windows
@REM Licensed under the Apache License, Version 2.0

@IF "%JAVA_HOME%" == "" (
  SET JAVACMD=java.exe
) ELSE (
  SET JAVACMD="%JAVA_HOME%\bin\java.exe"
)

SET MAVEN_WRAPPER_JAR=.mvn\wrapper\maven-wrapper.jar
SET WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

%JAVACMD% -classpath %MAVEN_WRAPPER_JAR% "-Dmaven.multiModuleProjectDirectory=%CD%" %MAVEN_OPTS% %WRAPPER_LAUNCHER% %*
