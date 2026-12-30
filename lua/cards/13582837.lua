-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13582837, "Infernity Randomizer", function(c)
  c:ignition{ range = { "monster" }, description = "you can draw 1 card and reveal it.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
