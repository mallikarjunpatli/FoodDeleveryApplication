FROM tomcat:10.1-jdk25-temurin

COPY FoodDeliveryApplication.war /usr/local/tomcat/webapps/FoodDeliveryApplication.war

EXPOSE 8080
