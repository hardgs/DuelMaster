-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24550676, "Lunalight Leo Dancer", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects." }
  c:ignition{ range = { "monster" }, description = "This card can make a second attack during each Battle Phase.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) end }
end)
