buildscript {
repositories {
google()
mavenCentral()
}
dependencies {
// Android Gradle Plugin
classpath("com.android.tools.build:gradle:8.1.2")
// Google Services plugin for Firebase
classpath("com.google.gms:google-services:4.4.4")
}
}

allprojects {
repositories {
google()
mavenCentral()
}
}

// Clean task
tasks.register<Delete>("clean") {
delete(rootProject.buildDir)
}
