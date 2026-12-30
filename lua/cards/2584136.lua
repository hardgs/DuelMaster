-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2584136, "Shocktopus", function(c)
  c:trigger{ range = { "grave" }, description = "That monster's ATK becomes 0, also it cannot change its battle position.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
end)
