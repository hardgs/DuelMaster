-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37457534, "Ancient Gear Tank", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 600 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 600, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "Inflict 600 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
end)
