-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83404468, "The Toil of the Normal", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of 1 Effect Monster on the field, until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "Add 1 \"The Toil of the Normal\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "the toil of the normal" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
