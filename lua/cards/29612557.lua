-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29612557, "Cyclone Boomerang", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 500 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "Destroy all Spell and Trap Cards on the field", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) kit.op(g, { op = "damage", n = 100, who = "opponent" }) end }
end)
