-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69572169, "Elemental HERO Flash", function(c)
  c:trigger{ range = { "grave" }, description = "add that target to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
