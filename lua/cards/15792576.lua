-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15792576, "Sky Scourge Cidhels", function(c)
  c:trigger{ range = { "monster" }, description = "Add 1 LIGHT Fairy or 1 DARK Fiend monster from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "LIGHT", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
