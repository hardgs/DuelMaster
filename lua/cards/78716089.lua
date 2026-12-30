-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78716089, "Theorealize Ephemeral Lull", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you can Special Summon 1 \"Artmage\" monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "artmage" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
