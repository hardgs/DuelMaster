-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60508057, "Raidraptor - Napalm Dragonius", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 600 damage to your opponent, also monsters in your possession cannot activate their effects for the rest of this turn, except \"Raidraptor\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Raidraptor\" monster from your Deck, but it has its effects negated.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "raidraptor" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
