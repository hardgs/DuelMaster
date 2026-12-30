-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8414337, "Dust Storm of Gusto", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent cannot activate cards or effects when \"Gusto\" monsters you control declare their attacks this turn.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
