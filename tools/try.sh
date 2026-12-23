#!/bin/bash
# try.sh "<cpu core>" "<cputype>" "<cycles>" : 100s run, report whether frames at 90s/95s differ
cd "$(dirname "$0")"; cp dbx.conf $HOME/tmp/claude/dbx.bak
sed -i "s/^core=.*/core=$1/; s/^cputype=.*/cputype=$2/; s/^cycles=.*/cycles=$3/" dbx.conf
pkill -x dosbox-x; pkill -x Xvfb; ./rec.sh 100 $HOME/tmp/claude/t.mp4
for t in 90 95 99; do ffmpeg -loglevel error -y -ss $t -i $HOME/tmp/claude/t.mp4 -frames:v 1 -vf scale=160:120 $HOME/tmp/claude/t_$t.png; done
cmp -s $HOME/tmp/claude/t_90.png $HOME/tmp/claude/t_99.png && echo "$*: FROZEN" || echo "$*: RUNNING"
cp $HOME/tmp/claude/dbx.bak dbx.conf
