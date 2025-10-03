#!/bin/bash

find . -type f -exec wc -l {} + | 
    sort -nr | 
    head -5
