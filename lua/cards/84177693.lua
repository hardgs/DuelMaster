-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84177693, "Radiant Jeral", function(c)
  c:trigger{ range = { "grave" }, description = "gain 1000 Life Points if \"The Sanctuary in the Sky\" is on the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
