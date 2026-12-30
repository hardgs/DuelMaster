-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50383626, "Darkest Diabolos, Lord of the Lair", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your GY (if it was there when you Tributed) or hand (even if not).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
