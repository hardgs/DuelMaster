-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33700664, "Trirealm Rift Vilvortex", function(c)
  c:quick{ range = { "monster" }, description = "your opponent cannot activate cards or effects.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
