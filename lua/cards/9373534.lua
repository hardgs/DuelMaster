-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9373534, "Fuhma Shuriken", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 700 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "Inflict 700 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "damage", n = 700, who = "opponent" }) end }
end)
