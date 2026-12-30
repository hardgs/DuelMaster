-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25592142, "Astellar of the White Forest", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 LIGHT Spellcaster Tuner from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", attribute = "LIGHT", typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
