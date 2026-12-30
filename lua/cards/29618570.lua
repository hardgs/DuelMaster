-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29618570, "Gray Wing", function(c)
  c:ignition{ range = { "monster" }, description = "Discard 1 card from your hand during your Main Phase 1.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
