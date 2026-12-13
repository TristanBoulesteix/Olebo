#!/bin/sh
cd "/home/ubuntu/Olebo" || exit
cp /var/opt/olebo/config.properties Website/src/jvmMain/resources/config.properties
cp /etc/letsencrypt/live/olebo.fr/keystore.jks Website/src/jvmMain/resources/keystore.jks
./gradlew :Website:installDist
docker build -t olebo-website .
docker stop website || true && docker rm website || true
docker run -p 80:8080 -p 443:8443 -v /home/ubuntu/Olebo_releases:/app/bin/releases --name website olebo-website
