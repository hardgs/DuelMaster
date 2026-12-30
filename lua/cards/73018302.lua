-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73018302, "Hunter of Black Feathers", function(c)
  c:ignition{ range = { "monster" }, description = "you can send 1 card from your hand to the Graveyard to select and destroy 1 face-up monster your opponent controls.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
