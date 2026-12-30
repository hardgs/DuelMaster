-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98864751, "Air Cracking Storm", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it can make a second attack during this Battle Phase.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
