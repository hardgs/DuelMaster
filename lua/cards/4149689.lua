-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4149689, "Goblin Fan", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it.", condition = function(g) return kit.check_cond(g, { t = "event", event = "summoned" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
