-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85562745, "Dark Room of Nightmare", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 300 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
