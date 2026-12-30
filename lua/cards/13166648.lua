-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13166648, "Double Dragon Descent", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 LIGHT Dragon-Type Xyz Monster from your Extra Deck in Attack Position, then the attacking monster attacks it instead, and you proceed to damage calculation.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "attack", race = "Dragon", attribute = "LIGHT", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
