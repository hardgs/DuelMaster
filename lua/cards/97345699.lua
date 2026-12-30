-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97345699, "Vesper Girsu", function(c)
  c:ignition{ range = { "monster" }, description = "Banish all cards in your opponent's hand face-up, until the End Phase.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
  c:ignition{ range = { "monster" }, description = "Your opponent cannot activate monster effects this turn.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" }) end }
end)
