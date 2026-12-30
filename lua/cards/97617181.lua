-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97617181, "Galaxy Zero", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it in face-up Attack Position and equip it with this card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "photon" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
  c:activate{ range = { "hand" }, description = "you can destroy this card instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
