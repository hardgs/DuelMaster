-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35614780, "Light End Sublimation Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, also you cannot Special Summon for the rest of this turn, except Dragon monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
