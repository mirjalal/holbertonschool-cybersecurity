#!/bin/bash
grep -Rl "password =" "$1"  2> >(grep -v "Permission denied" >&2)
