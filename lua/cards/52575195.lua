-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52575195, "Vivid Knight", function(c)
  c:quick{ range = { "monster" }, description = "Banish that monster you control until your next Standby Phase, and if you do, Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
