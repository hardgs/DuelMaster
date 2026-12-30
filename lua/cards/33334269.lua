-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33334269, "D/D Ghost", function(c)
  c:trigger{ range = { "grave" }, description = "send 1 card from your Deck to the Graveyard with that name.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK", names = { "d/d" }, exclude = "d/d ghost" } }) end, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
