-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62379337, "Violet Witch", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 Plant-Type monster with 1500 or less DEF from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Plant", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
