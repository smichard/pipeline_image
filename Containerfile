FROM catthehacker/ubuntu:act-24.04

RUN install -d -m 0755 /etc/apt/keyrings \
   && curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg \
        | gpg --dearmor -o /etc/apt/keyrings/cloud.google.gpg \
   && echo \
        "deb [signed-by=/etc/apt/keyrings/cloud.google.gpg] \
             https://packages.cloud.google.com/apt cloud-sdk main" \
        > /etc/apt/sources.list.d/google-cloud-sdk.list \
   && apt-get update \
   && apt-get install -y --no-install-recommends google-cloud-cli \
 && rm -rf /var/lib/apt/lists/* /tmp/*
 