#!/bin/bash


docker logs web 2>&1 | grep -E '" 404 [0-9]+ "' | grep -oE '^([0-9]{1,3}\.){3}[0-9]{1,3}'

