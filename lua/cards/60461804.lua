-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60461804, "Destiny HERO - Destroyer Phoenix Enforcer", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 \"Destiny HERO\" monster from your GY during the Standby Phase of the next turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "destiny hero" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
