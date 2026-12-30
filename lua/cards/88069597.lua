-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88069597, "Predaponics", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower \"Predaplant\" monster from your hand or GY, but negate its effects (even if this card leaves the field).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "predaplant" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
