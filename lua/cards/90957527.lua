-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90957527, "Gladiator Beast Gaiodiaz", function(c)
  c:ignition{ range = { "monster" }, description = "you can return it to the Extra Deck to Special Summon 2 \"Gladiator Beast\" monsters from your Deck, except \"Gladiator Beast Spartacus\".", operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
