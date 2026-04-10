import java.io.File

val localFlutterMavenRepo = rootProject.file("local_flutter_maven")

allprojects {
    repositories {
        if (localFlutterMavenRepo.exists()) {
            maven {
                url = uri(localFlutterMavenRepo)
            }
        }
        google()
        mavenCentral()
    }
}

val workspaceName = rootDir.parentFile.name
val androidBuildRoot =
    if (System.getProperty("os.name").startsWith("Windows", ignoreCase = true)) {
        val publicRoot = File(System.getenv("PUBLIC") ?: "C:/Users/Public")
        File(publicRoot, "ExpenseTrackerBuild/$workspaceName")
    } else {
        file("../../build")
    }

rootProject.buildDir = androidBuildRoot

subprojects {
    buildDir = File(androidBuildRoot, project.name)
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
