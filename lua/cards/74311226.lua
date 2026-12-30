-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74311226, "Atlantean Dragoons", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 Sea Serpent-Type monster from your Deck to your hand, except \"Atlantean Dragoons\".", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Sea Serpent", names = { "atlantean dragoons" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
