-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7293697, "Perfect Toon World", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Toon\" card, or 1 card that mentions a \"Toon\" card by name, from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "toon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
