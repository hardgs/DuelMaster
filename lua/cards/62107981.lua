-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62107981, "Elemental HERO Knospe", function(c)
  c:trigger{ range = { "monster" }, description = "It gains 100 ATK and loses 100 DEF.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 100, def = 0, dur = "permanent" }) end }
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent cannot target this card for an attack, and this card can attack your opponent directly." }
end)
