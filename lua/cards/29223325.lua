-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29223325, "Artifact Ignition", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy that target, and if you do, Set 1 \"Artifact\" monster directly from your Deck to your Spell & Trap Zone as a Spell Card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
