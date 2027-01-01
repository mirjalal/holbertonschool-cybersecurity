#!/bin/bash
grep -rl "password =" "$1"  2> >(grep -v "Permission denied" >&2)
