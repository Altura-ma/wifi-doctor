#!/usr/bin/env bash
# Offline tests: feed saved system_profiler output, check the advice.
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
expect() { # fixture pattern description
  out=$(./wifi-doctor --input "test/fixtures/$1" --no-color)
  if grep -qF -- "$2" <<<"$out"; then echo "ok   $3"; else echo "FAIL $3"; echo "$out"; fail=1; fi
}
expect crowded-5ghz.txt "set the 5 GHz channel to 52" "crowded 5 GHz -> suggests free channel"
expect crowded-5ghz.txt "SNR 47 dB" "parses signal and noise"
expect weak-24ghz.txt "WEP security can be cracked" "flags WEP"
expect weak-24ghz.txt "Signal is very weak" "flags weak signal"
expect weak-24ghz.txt "Use 20 MHz" "flags 40 MHz on 2.4 GHz"
expect weak-24ghz.txt "set the 2.4 GHz channel to 11" "2.4 GHz picks 11 when 1 and 6 are busy"
./wifi-doctor --input test/fixtures/weak-24ghz.txt --no-color >/dev/null
if [ $? -eq 2 ]; then echo "ok   exit code 2 on problems"; else echo "FAIL exit code"; fail=1; fi
exit $fail
