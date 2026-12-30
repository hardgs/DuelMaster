-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43534808, "Token Collector", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from the GY (if it was there when the Token was Special Summoned) or hand (even if not).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
