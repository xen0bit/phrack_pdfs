#!/bin/bash
# Mirror txts
wget -r -np -nH --cut-dirs=N --reject "index.html*" -A "txt" https://archives.phrack.org/issues/
# reorder 1.txt ahead of 11.txt etc... and concatenate
find ./issues/ -type d -execdir bash -c 'cd "{}" && cat $(ls | sort -V) > out.txt' \;
# Convert to PDF
find ./issues/ -type d -execdir bash -c 'cd "{}" && libreoffice --convert-to "pdf" out.txt' \;
# Lift and rename PDF by issue
find ./issues/ -type d -execdir bash -c 'cd "{}" && cp out.pdf /export/phrack_issue_$(basename "{}").pdf' \;
