-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17209452, "Kewl Tune Rotary", function(c)
  c:trigger{ range = { "grave" }, description = "Look at your opponent's hand", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Kewl Tune\" Spell/Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "kewl tune" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
