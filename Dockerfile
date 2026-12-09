FROM tomcat:10.1-jdk25-temurin

RUN sed -i 's/<Server port="8005"/<Server port="-1"/' /usr/local/tomcat/conf/server.xml

COPY FoodDeliveryApplication.war /usr/local/tomcat/webapps/FoodDeliveryApplication.war

EXPOSE 8080
