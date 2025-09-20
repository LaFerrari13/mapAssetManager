#!/bin/sh
#./gradlew clean build -PwithAngular=true -PuseChromium=true
./gradlew clean build -PwithAngular=true
docker build -t LaFerrari13/mapAssetManager:latest --build-arg APP_FILE=build/libs/mapAssetManager.jar --no-cache .
docker run -p 8080:8080 --memory="384m" --network="host" LaFerrari13/mapAssetManager:latest
