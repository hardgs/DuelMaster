-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52123534, "Kumenyo, the Nine-Hued Deer", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by card effects." }
  c:ignition{ range = { "monster" }, description = "Draw 2 cards instead of 1 for your normal draw during your Draw Phase.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
