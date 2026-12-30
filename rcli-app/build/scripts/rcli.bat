@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem
@rem SPDX-License-Identifier: Apache-2.0
@rem

@if "%DEBUG%"=="" @echo off
@rem ##########################################################################
@rem
@rem  rcli startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables with windows NT shell
if "%OS%"=="Windows_NT" setlocal

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
@rem This is normally unused
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%..

@rem Resolve any "." and ".." in APP_HOME to make it shorter.
for %%i in ("%APP_HOME%") do set APP_HOME=%%~fi

@rem Add default JVM options here. You can also use JAVA_OPTS and RCLI_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS=

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if %ERRORLEVEL% equ 0 goto execute

echo. 1>&2
echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH. 1>&2
echo. 1>&2
echo Please set the JAVA_HOME variable in your environment to match the 1>&2
echo location of your Java installation. 1>&2

goto fail

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto execute

echo. 1>&2
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME% 1>&2
echo. 1>&2
echo Please set the JAVA_HOME variable in your environment to match the 1>&2
echo location of your Java installation. 1>&2

goto fail

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\lib\rcli-app-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\rcli-lib-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\rcli-tty-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\rcli-kitty-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\rcli-ansi-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\rcli-core-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\remote-creation-jvm-1.0.0-alpha26.jar;%APP_HOME%\lib\remote-creation-expression-1.0.0-alpha26.jar;%APP_HOME%\lib\remote-creation-compose-jvm-1.0.0-alpha26.jar;%APP_HOME%\lib\remote-core-1.0.0-alpha26.jar;%APP_HOME%\lib\remote-creation-core-1.0.0-alpha26.jar;%APP_HOME%\lib\skiko-awt-runtime-linux-x64-0.158.0.jar;%APP_HOME%\lib\skiko-awt-0.158.0.jar;%APP_HOME%\lib\clikt-mordant-jvm-5.2.1.jar;%APP_HOME%\lib\runtime-annotation-jvm-1.11.0.jar;%APP_HOME%\lib\runtime-desktop-1.11.0.jar;%APP_HOME%\lib\kotlinx-coroutines-core-jvm-1.11.0.jar;%APP_HOME%\lib\kotlinx-serialization-core-jvm-1.13.0.jar;%APP_HOME%\lib\kotlinx-serialization-json-jvm-1.13.0.jar;%APP_HOME%\lib\clikt-jvm-5.2.1.jar;%APP_HOME%\lib\mordant-omnibus-jvm-3.1.1.jar;%APP_HOME%\lib\collection-jvm-1.7.0.jar;%APP_HOME%\lib\annotation-jvm-1.9.1.jar;%APP_HOME%\lib\mordant-jvm-jna-jvm-3.1.1.jar;%APP_HOME%\lib\mordant-jvm-ffm-jvm-3.1.1.jar;%APP_HOME%\lib\mordant-jvm-graal-ffi-jvm-3.1.1.jar;%APP_HOME%\lib\mordant-jvm-3.1.1.jar;%APP_HOME%\lib\colormath-jvm.jar;%APP_HOME%\lib\kotlin-stdlib-2.4.21.jar;%APP_HOME%\lib\annotations-23.0.0.jar;%APP_HOME%\lib\jline-terminal-jni-4.7.1.jar;%APP_HOME%\lib\jline-terminal-4.7.1.jar;%APP_HOME%\lib\jspecify-1.0.0.jar;%APP_HOME%\lib\icu4j-79.1.jar;%APP_HOME%\lib\jline-native-4.7.1.jar;%APP_HOME%\lib\jbr-api-1.5.0.jar;%APP_HOME%\lib\jna-5.19.1.jar


@rem Execute rcli
"%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %RCLI_OPTS%  -classpath "%CLASSPATH%" codes.ingram.rcli.app.MainKt %*

:end
@rem End local scope for the variables with windows NT shell
if %ERRORLEVEL% equ 0 goto mainEnd

:fail
rem Set variable RCLI_EXIT_CONSOLE if you need the _script_ return code instead of
rem the _cmd.exe /c_ return code!
set EXIT_CODE=%ERRORLEVEL%
if %EXIT_CODE% equ 0 set EXIT_CODE=1
if not ""=="%RCLI_EXIT_CONSOLE%" exit %EXIT_CODE%
exit /b %EXIT_CODE%

:mainEnd
if "%OS%"=="Windows_NT" endlocal

:omega
