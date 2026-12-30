-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49511705, "Proton Blast", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 card your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Look at your opponent's hand and discard 1 card from their hand.", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
