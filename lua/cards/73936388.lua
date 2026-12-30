-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73936388, "Mirage Swordsman", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your GY (if it was there when the monster was destroyed) or hand (even if not).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 7 or lower monster that is \"Flame Swordsman\" or mentions it, from your Deck or Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "flame swordsman" }, levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
