-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84117021, "Spell Wall", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "your opponent cannot activate cards or effects.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
