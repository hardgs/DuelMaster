-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54020393, "Enneacraft Release", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish it;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "enneacraft" }, exclude = "extra deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
