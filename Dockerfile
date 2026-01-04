FROM tomcat:8-jre11
# Create webapps directory
RUN mkdir -p /usr/local/tomcat/webapps

# Remove default apps (if any)
RUN rm -rf /usr/local/tomcat/webapps/*
# Copy WAR as ROOT app
COPY target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]

