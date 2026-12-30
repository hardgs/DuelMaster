-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82016179, "Sylvan Charity", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 3 cards, then, if you have a \"Sylvan\" card in your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)
