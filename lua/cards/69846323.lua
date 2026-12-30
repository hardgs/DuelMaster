-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69846323, "Piercing Moray", function(c)
  c:continuous{ stat = { atk = 600, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 600 ATK." }
  c:trigger{ range = { "monster" }, description = "inflict piercing Battle Damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
