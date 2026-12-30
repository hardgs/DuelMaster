-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93023479, "Gravekeeper's Recruiter", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 \"Gravekeeper's\" monster with 1500 or less DEF from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gravekeeper's" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
