-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16605586, "Destiny HERO - Denier", function(c)
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
