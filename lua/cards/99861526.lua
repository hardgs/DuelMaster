-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99861526, "Submarineroid", function(c)
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack your opponent directly, but when it does so using this effect, the battle damage inflicted to your opponent is the original ATK of this card." }
  c:ignition{ range = { "monster" }, description = "You can change this card to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)
