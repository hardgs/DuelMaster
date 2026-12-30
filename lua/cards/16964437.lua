-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16964437, "Dark Horizon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 DARK Spellcaster-Type monster from your Deck with ATK less than or equal to the damage you took.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
