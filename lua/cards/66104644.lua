-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66104644, "Magister of Endymion", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon 1 monster from your Deck that you can place a Spell Counter on.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
