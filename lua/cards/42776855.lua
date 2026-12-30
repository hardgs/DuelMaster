-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42776855, "Follow Wing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it cannot be destroyed by battle or your opponent's card effects.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = false }) end }
  c:activate{ description = "You can destroy that opponent's monster, and if you do, the targeted Synchro Monster gains ATK equal to the original ATK of the destroyed monster, until the end of this turn.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "spell" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "left_field" }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
