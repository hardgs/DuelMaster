-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97007933, "Hi-Speedroid Kendama", function(c)
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
