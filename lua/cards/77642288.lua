-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77642288, "Gladiator Beast Secutor", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon 2 \"Gladiator Beast\" monsters from your Deck, except \"Gladiator Beast Secutor\".", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", names = { "gladiator beast" }, exclude = "gladiator beast secutor" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
