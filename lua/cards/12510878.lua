-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12510878, "Neo-Parshath, the Sky Paladin", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by Tributing 1 \"Airknight Parshath\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:trigger{ range = { "monster" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
