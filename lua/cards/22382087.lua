-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22382087, "Garum the Storm Vassal", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 monster with 800 ATK and 1000 DEF from your Deck to your hand, except \"Garum the Storm Vassal\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "garum the storm vassal" }, exclude = "deck", atk = 800 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
