# Use official Tomcat 9 image as base
FROM tomcat:9.0

# Remove default web applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the sample WAR file to Tomcat webapps directory
COPY sample.war /usr/local/tomcat/webapps/

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat server
CMD ["catalina.sh", "run"]
