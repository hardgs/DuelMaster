-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86801871, "Cobra Jar", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon 1 \"Poisonous Snake Token\" (Reptile-Type/EARTH/3 Stars/ATK 1200/DEF 1200).", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "any", attribute = "EARTH", names = { "poisonous snake token" }, atk = 1200, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
