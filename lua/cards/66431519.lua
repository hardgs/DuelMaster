-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66431519, "Sacred Fire King Garunix", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your GY (if it was there when the monster was destroyed) or hand (even if not).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
