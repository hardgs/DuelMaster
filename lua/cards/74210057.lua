-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74210057, "Texchanger", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate that attack, then Special Summon 1 Cyberse Normal Monster from your hand, Deck, or GY.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
