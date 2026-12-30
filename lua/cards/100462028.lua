-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100462028, "Dunamis Magistus", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the Extra Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"Magistus\" monster of the same type (Fusion, Synchro, Xyz, Link) from your Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "magistus" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
