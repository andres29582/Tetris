@echo off
echo Compilando codigo principal...
javac -cp "libs/*" -d bin src/main/java/tetris/domain/*.java src/main/java/tetris/events/*.java src/main/java/tetris/io/*.java src/main/java/tetris/engine/*.java src/main/java/tetris/ui/*.java src/main/java/tetris/app/*.java src/main/java/tetris/util/*.java

echo Compilando tests...
javac -cp "libs/*;bin" -d bin src/test/java/tetris/domain/*.java src/test/java/tetris/util/*.java

echo Compilacion completada!
echo.
echo Para ejecutar el juego:
echo java -cp "libs/*;bin" tetris.app.Main
echo.
echo Para ejecutar tests:
echo java -cp "libs/*;bin" org.junit.runner.JUnitCore tetris.domain.PartidaTest
echo.
echo Para verificar dispositivos de audio (recomendado antes de presentaciones):
echo java -cp "libs/*;bin" tetris.util.AudioGenerator --list-audio
echo.
echo Para generar musica de ejemplo:
echo java -cp "libs/*;bin" tetris.util.AudioGenerator