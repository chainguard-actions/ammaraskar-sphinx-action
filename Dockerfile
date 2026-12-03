FROM python:3-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

LABEL "maintainer"="Ammar Askar <ammar@ammaraskar.com>"

# Needed to invoke the Sphinx Makefile.
RUN apt-get -y update && apt-get -y install make

ADD requirements.txt requirements.txt
RUN pip install -r requirements.txt

ADD entrypoint.py /entrypoint.py
ADD sphinx_action /sphinx_action

ENTRYPOINT ["/entrypoint.py"]