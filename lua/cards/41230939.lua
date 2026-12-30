-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41230939, "Cyberdark Horn", function(c)
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:trigger{ range = { "grave" }, description = "destroy the monster equipped to it by its effect, instead.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
