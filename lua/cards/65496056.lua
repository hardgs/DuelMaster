-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65496056, "Codarus", function(c)
  c:ignition{ range = { "monster" }, description = "send those targets to the Graveyard.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
