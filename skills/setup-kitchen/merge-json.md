# Merge a JSON fragment

Merge a fragment into a JSON settings file without losing keys or entries.

1. Missing target: create it from the fragment and stop.
2. Stop if the target is invalid JSON (`jq empty`).
3. Copy the target to `<file>.bak`.
4. Merge. Objects merge recursively. Arrays keep existing entries in their order and append fragment entries not already present, so hook indexes (which Codex hook trust depends on) never shift. Other fragment values overwrite.

   ```sh
   jq -s 'def m($a;$b): reduce ($b|keys[]) as $k ($a; .[$k] = (if ($a[$k]|type)=="object" and ($b[$k]|type)=="object" then m($a[$k];$b[$k]) elif ($b[$k]|type)=="array" then (($a[$k]//[]) as $x | $x + [$b[$k][] | select(. as $e | $x | index([$e]) | not)]) else $b[$k] end)); m(.[0];.[1])' "<file>.bak" "<fragment>" > "<file>"
   ```

5. Validate with `jq empty`. On any failure, restore `<file>` from `<file>.bak`. Delete `<file>.bak` in both cases.

To replace an array entry instead of adding beside it, such as a changed hook, delete the old entry from `<file>` before step 3.
