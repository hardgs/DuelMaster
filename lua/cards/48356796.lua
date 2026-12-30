-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48356796, "Mystical Cards of Light", function(c)
  c:activate{ range = { "hand" }, description = "you can draw 2 cards instead of 1 for your normal draw.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
