-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63465535, "Underground Arachnid", function(c)
  c:ignition{ range = { "monster" }, description = "you can destroy the monster equipped to this card by its effect instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
