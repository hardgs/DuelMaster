-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23693634, "Colossal Fighter", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 100 ATK for every Warrior-Type monster in any Graveyard.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 100, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "grave" }, description = "Special Summon that target.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster", race = "Warrior" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
