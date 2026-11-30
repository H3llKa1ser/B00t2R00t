# Java Application Archive Analysis (JAR)

## Steps:

#### 1) Unzip Java archive

    unzip -d /tmp/APP JAVA_APP.jar

### 2)  Check for a file named: application.properties

## Explanation:

### application.properties is a configuration file used in Spring Boot applications. It is typically used to define various properties that configure the behaviour of the application; the properties include database connection settings, logging configurations, and various other settings that the application needs.

#### 3) Check for sensitive information, like database credentials, etc

    cat /tmp/app/BOOT-INF/classes/application.properties 

    /opt/panda_search/src/main/java/com/panda_search/htb/panda_search/MainController.java 


## Other tools to use for analyzing a .jar file

### 1) jd-gui

    jd-gui cloudhosting-0.0.1.jar

Then go to 

    BOOT-INF -> classes -> application.properties

### 2) Fernflower

Link: https://github.com/fesh0r/fernflower https://github.com/MinecraftForge/FernFlower

Clone repo

```
git clone https://github.com/fesh0r/fernflower.git
```

Install and use JDK 17 (optional if you have it already installed)

```
sudo apt install openjdk-17-jdk
```
Set as default

```
sudo update-java-alternatives --list
```
```
sudo update-java-alternatives --set /usr/lib/jvm/java-1.17.0-openjdk-amd64
```

Build Fernflower

```
./gradlew build
```

Decompile target application

```
java -jar fernflower.jar APPLICATION-SNAPSHOT.jar out
```

Extract all source .java files

```
jar -xf APPLICATION-SNAPSHOT.jar
```

Analyze code

```
cd BOOT-INF/classes/
```
```
tree
```
