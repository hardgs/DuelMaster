-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55615891, "Elemental HERO Wild Wingman", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card to target 1 Spell/Trap Card on the field;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
