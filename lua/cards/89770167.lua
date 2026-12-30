-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89770167, "Prominence, Molten Swordsman", function(c)
  c:quick{ range = { "monster" }, description = "this card gains 300 ATK until the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
