#!/usr/bin/env bash
# Starts Splitwise Clone API in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh
source /infrastructure/api/restgym-mysql.sh

# MySQL, with the database created when the image is built (database/init.sh)
restgym_start_mysql

# The upstream configuration prints every SQL statement, which would fill the logs during long runs
restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=*,output=tcpserver,port=12345,address=127.0.0.1 \
        -Dfile.encoding=UTF-8 \
        "-Dspring.datasource.url=jdbc:mysql://127.0.0.1:3306/splitwise?useSSL=false&allowPublicKeyRetrieval=true" \
        -Dspring.datasource.username=root \
        -Dspring.datasource.password=very-secret-password \
        -jar /api/splitwise-clone-api.jar \
        --spring.jpa.show-sql=false
