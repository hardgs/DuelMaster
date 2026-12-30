-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66532962, "Magistus Chorozo", function(c)
  c:ignition{ range = { "monster" }, description = "negate the attack, and if you do, this card gains ATK equal to that monster's ATK (until the end of this turn)", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "monster" }, description = "you can return that monster to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
