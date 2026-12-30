-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37511832, "Sargasso Lighthouse", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Sargasso the D.D. Battlefield\" from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "selfLocation", where = "grave" }, { t = "event", event = "sent_to_grave" } } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "sargasso the d.d. battlefield" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
