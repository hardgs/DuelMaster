-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23219323, "Junk Warrior/Assault Mode", function(c)
  c:trigger{ range = { "grave" }, description = "return it to the Extra Deck", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, event = { "destroyed", "battle_destroyed" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "junk warrior" } } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon it (this is treated as a Synchro Summon).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
