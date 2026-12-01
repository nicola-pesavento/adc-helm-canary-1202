#!/bin/sh
echo P4START
id
echo TOK=$(gcloud auth print-access-token | cut -c1-6)
echo READ1=$(gcloud storage cat gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/log-d3688388-fd0f-4eff-b379-4652494737dc.txt 2>/dev/null | head -c 80 | tr -d "\n")
echo ADCWRITE1202 | gcloud storage cp - gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/probe-write-1202.txt
echo WRITEBACK=$(gcloud storage cat gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/probe-write-1202.txt)
gcloud storage rm gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/probe-write-1202.txt
echo RM=$?
curl -s -o /dev/null -w 'EGRESS=%{http_code}\n' https://github.com
echo P4END
