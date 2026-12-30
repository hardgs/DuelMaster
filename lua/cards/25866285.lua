-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25866285, "Naturia Stinkbug", function(c)
  c:ignition{ range = { "monster" }, description = "When a face-up \"Naturia\" monster you control is selected as an attack target, you can send this face-up card you control to the Graveyard to negate that attack and end the Battle Phase.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
