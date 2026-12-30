-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39730727, "Flawless Perfection of the Tenyi", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can draw 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
