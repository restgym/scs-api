#!/usr/bin/env bash
# Starts String Case Study (SCS) in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh

restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=*,output=tcpserver,port=12345,address=127.0.0.1 \
        -Dfile.encoding=UTF-8 \
        -jar /api/scs-api.jar
