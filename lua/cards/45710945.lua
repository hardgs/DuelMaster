-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45710945, "Galaxy-Eyes Tachyon Primal", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand to either field.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
