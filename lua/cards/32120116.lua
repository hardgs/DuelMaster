-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32120116, "Enma's Judgment", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy it", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
