-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56611470, "Artifacts Unleashed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "artifact" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
