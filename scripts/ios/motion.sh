#!/usr/bin/env bash
# One gesture, filmed: writes <dir>/<NN>_motion.png, a contact sheet of what moved (left to right, top to bottom,
# one picture every 100 ms, from just before the touch), so an agent that only sees stills can judge a transition:
# where things come from and go to, not how smooth it runs (the runner is slow).
#   bash scripts/ios/motion.sh results/<persona> <NN> tap X Y        (any gesture of gesture.sh)
set -euo pipefail
: "${UDID:?UDID missing}"
DIR=$1; NN=$2; shift 2
case "$DIR/" in results/*|/tmp/*|"${RUNNER_TEMP:-/tmp}"/*) ;; *) echo "write under results/"; exit 2 ;; esac
case "$DIR$NN" in *..*) echo "no .. in the path"; exit 2 ;; esac
mkdir -p "$DIR"; T=$(mktemp -d); REC=""
# A gesture that fails must not leave the recorder running: the next film would find the screen taken
trap 'if [ -n "$REC" ]; then kill -INT "$REC" 2>/dev/null || true; wait "$REC" 2>/dev/null || true; fi; rm -rf "$T"' EXIT
set -m; xcrun simctl io "$UDID" recordVideo --codec=h264 --force "$T/m.mp4" > "$T/rec.log" 2>&1 & REC=$!; set +m
for _ in $(seq 1 50); do grep -q "Recording started" "$T/rec.log" && break; sleep 0.1; done
ZERO=$(python3 -c "import time;print(time.time())")   # the film starts here; it ends with the last change on screen
sleep 0.5
GESTURE_PAUSE=0 bash "$(dirname "$0")/gesture.sh" "$@"
TOUCH=$(python3 -c "import time;print(time.time())")   # axe returns just after the finger lifts
sleep 2
kill -INT "$REC" 2>/dev/null || true; wait "$REC" 2>/dev/null || true; REC=""
[ -s "$T/m.mp4" ] || { echo "the gesture was done, but the film failed: take a normal screenshot"; exit 0; }
SS=$(python3 -c "print(max(0, round($TOUCH-$ZERO-1.2,2)))")
ffmpeg -v error -y -ss "$SS" -i "$T/m.mp4" -vf "tpad=stop_mode=clone:stop_duration=3,fps=10,scale=230:-1,tile=8x3:padding=6:color=gray" -frames:v 1 "$DIR/${NN}_motion.png"
echo "wrote $DIR/${NN}_motion.png: read it, then take a normal screenshot"
