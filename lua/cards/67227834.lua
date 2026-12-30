-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67227834, "Magic Formula", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 700 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "Gain 1000 LP.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
