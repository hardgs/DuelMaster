-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10591919, "Morphtronic Scopen", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 \"Morphtronic\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "morphtronic" }, level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
