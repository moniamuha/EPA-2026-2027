#file for building Docker running Ubuntu linux

#new ubuntu os as base
FROM ubuntu:latest
#copies script.sh from local to root of ubuntu system
COPY script.sh /
#permission to run as exec program
RUN chmod u+x /script.sh
#whenever container launched, script.sh runs
ENTRYPOINT {"/script.sh"}
