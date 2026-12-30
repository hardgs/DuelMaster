-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20721759, "Icy Crevasse", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "send that target to the Graveyard", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
