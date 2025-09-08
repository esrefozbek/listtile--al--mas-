allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir = rootProject.layout.buildDirectory.dir("../../build")

subprojects {
    layout.buildDirectory.set(newBuildDir.get().dir(name))
}

subprojects {
    evaluationDependsOn(":app") // sadece gerekiyorsa
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
