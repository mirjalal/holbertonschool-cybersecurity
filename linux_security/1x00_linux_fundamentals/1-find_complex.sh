#!/bin/bash
find "$1" -type f -mtime -7 -size +1M ! -name "*.gz" 2> >(grep -v "Permission denied" >&2)
