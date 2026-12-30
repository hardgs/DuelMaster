-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41488249, "Primite Howl", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you take no battle damage from battles involving your declared Normal Monsters or your \"Primite\" monsters (for the rest of this turn), then if you control no monsters", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
  c:activate{ description = "you can Special Summon 1 declared Normal Monster from your Deck or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
