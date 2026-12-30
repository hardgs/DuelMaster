-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85519211, "Minefield Eruption", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 1000 damage to your opponent for each face-up \"Mine Golem\" on your side of the field.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
