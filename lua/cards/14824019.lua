-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14824019, "Spellbook Magician of Prophecy", function(c)
  c:trigger{ range = { "monster" }, description = "Add 1 \"Spellbook\" Spell from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spellbook" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
