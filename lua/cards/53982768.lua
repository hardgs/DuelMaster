-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53982768, "Dark Ruler Ha Des", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of monsters destroyed by battle with Fiend monsters you control.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
