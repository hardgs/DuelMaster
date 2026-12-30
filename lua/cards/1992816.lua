-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1992816, "Number 9: Dyson Sphere", function(c)
  c:quick{ range = { "monster" }, description = "Negate the attack (this is a Quick Effect).", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card can attack your opponent directly this turn." }
end)
