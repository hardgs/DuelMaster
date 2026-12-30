-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36021814, "King of the Skull Servants", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
