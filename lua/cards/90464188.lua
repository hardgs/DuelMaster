-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90464188, "Obsidian Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of Spell and Trap Cards that target only 1 face-up DARK monster you control, and destroy them.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
