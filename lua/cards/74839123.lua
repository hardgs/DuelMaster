-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74839123, "Frightfur Sanctuary", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the Extra Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "frightfur" }, isFusion = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
