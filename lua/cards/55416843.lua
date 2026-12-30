-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55416843, "Feast of the Wild LV5", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon up to 2 Level 5 Warrior-Type monsters from your hand and/or Graveyard, but their effects are negated, also, for the rest of this turn, they cannot attack.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior", level = 5 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
