-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79858629, "Exosister Irene", function(c)
  c:ignition{ range = { "monster" }, description = "draw 1 card, then if you control \"Exosister Sophia\", you gain 800 LP.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
