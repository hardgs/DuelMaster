-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26684111, "The Sacred Waters in the Sky", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can gain 500 LP for each \"Hyperion\" and \"The Agent\" monster you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
