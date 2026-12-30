-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56856951, "Meteor Flare", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 2000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
  c:activate{ description = "you can add it to your hand instead of conducting your normal draw during your Draw Phase.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
