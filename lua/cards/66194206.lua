-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66194206, "Lightsworn Judgment", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can add 1 \"Judgment Dragon\" from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "judgment dragon" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
