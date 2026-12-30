-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7614732, "Greater Polymerization", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "This card cannot be destroyed by card effects.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "indestructible_effect", dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "inflict piercing battle damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
