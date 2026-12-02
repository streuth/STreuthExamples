#!/bin/sh
set -eu
cd "${REHEARSAL_DIR:?Set an isolated rehearsal directory}"
rt="${RUNTIME_ROOT:?Set the runtime checkout}"
br="${BROWSER_BUILD:?Set the compiled Browser build directory}"
cp="$rt/out/artifacts/STreuth_jar/STreuth.jar:$br/classes/java/main:$br/resources/main:$br/install/STreuthBrowser/lib/*:."
jdk=/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home/bin
"$jdk/javac" -cp "$cp" -d . Demo.java
exec "$jdk/java" -Djava.awt.headless=true -Djavafx.cachedir="$PWD/fx" -Duser.home="$PWD/home" -Dstreuth.browser.preferencesNode=/recording-rehearsal-IDCLCb -cp "$cp" streuth.browser.Demo "$@"
