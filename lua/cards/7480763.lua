-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7480763, "Artifact Dagda", function(c)
  c:quick{ range = { "monster" }, description = "You can Special Summon 1 \"Artifact\" monster from your GY in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", names = { "artifact" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
