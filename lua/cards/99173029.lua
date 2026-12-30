-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99173029, "Spiritual Energy Settle Machine", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card from your hand during each of your End Phases.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
