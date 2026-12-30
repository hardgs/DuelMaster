-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93260132, "Spell Shattering Arrow", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, inflict 500 damage to your opponent for each.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
