-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94664694, "Mad Archfiend", function(c)
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
