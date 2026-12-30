-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86240887, "Buster Blader, the Dragon Destroyer Swordsman", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack directly.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
