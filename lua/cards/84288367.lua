-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84288367, "Aiwass, Divine Spirit of the Law", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Aleister\" monster from your Deck to your hand, then if this effect was activated on the field, immediately after this effect resolves", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "aleister" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
