-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25451652, "Darklord Morningstar", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent cannot target this card with card effects." }
  c:ignition{ range = { "monster" }, description = "and if you do, gain 500 LP for each \"Darklord\" card sent to the GY by this effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
