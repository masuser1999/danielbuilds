#!/bin/sh
# Expand selected providers into isolated build targets and bounded runner batches.
set -eu

jq -er '
    def emit($name; $value): "\($name)=\($value | tojson)";
    def batches($channel):
        map(select(.batch == $channel))
        | [range(0; length; 3) as $i | .[$i:$i+3]
           | {name: (map(.app + " - " + .label) | join("; ")), setup: "", targets: map(.target)}];
    def jobs($apps):
        [.[] | . as $provider | .targets | to_entries[]
            | {label: $provider.label, batch: ($provider.batch // ""),
               setup: ($provider.setup // ""), app: .value,
               target: {script: $provider.script, arg: .key}}]
        | (if ($apps | length) > 0 then map(select(.app as $a | ($apps | index($a)) != null)) else . end)
        | ([.[] | select(.batch == "")
            | {name: (.app + " - " + .label), setup, targets: [.target]}]
           + batches("stable") + batches("beta"));

    (env.PATCH_APPS // "" | split(",") | map(gsub("^\\s+|\\s+$"; "")) | map(select(length > 0))) as $apps
    | . as $providers
    | ($providers | map(.choice)) as $known
    | (env.PATCH_ORGS // "[]" | if . == "" then "[]" else . end | fromjson) as $scheduled
    | (if (env.PATCH_ORG // "") != "" then [env.PATCH_ORG] else $scheduled end) as $selected
    | if ($known | unique | length) != ($known | length) then
        error("Duplicate provider choice")
      elif ($selected | type) != "array" or any($selected[]; . as $choice | ($known | index($choice)) == null) then
        error("Unknown patch provider selection")
      elif any($providers[]; (.targets | length) == 0 or
            ((.batch // "") as $batch | ["", "stable", "beta"] | index($batch)) == null or
            ((.batch // "") != "" and (.setup // "") != "")) then
        error("Invalid provider targets, batch or setup")
      elif ($providers | jobs($apps) | length) > 254 then
        error("Patch catalog exceeds the 254-job budget; consolidate targets before adding more")
      else
        ($providers | map(select(.choice as $choice | $selected | index($choice))) | jobs($apps)) as $jobs
        | emit("matrix"; {include: $jobs}), emit("has_jobs"; ($jobs | length > 0))
      end
' src/etc/providers.json >> "$GITHUB_OUTPUT"
