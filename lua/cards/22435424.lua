-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22435424, "Drytron Nu II", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY, but banish it when it leaves the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Drytron\" monster from your Deck to your hand, except \"Drytron Nu II\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "drytron" }, exclude = "drytron nu ii" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
