-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2932235, "Thousand Umbral Horror", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card, also you take no effect damage from your card effects this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
