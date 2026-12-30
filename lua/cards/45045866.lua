-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45045866, "Ocean's Keeper", function(c)
  c:trigger{ range = { "grave" }, description = "add 1 \"Thousand-Eyes Jellyfish\" or 1 \"Cranium Fish\" from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "thousand-eyes jellyfish" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
