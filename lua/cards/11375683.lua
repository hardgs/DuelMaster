-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11375683, "Tindangle Trinity", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Tindangle Base Gardna\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "tindangle base gardna" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gergonne's End\" from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gergonne's end" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
