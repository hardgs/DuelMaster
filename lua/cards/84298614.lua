-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84298614, "Powerful Rebirth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon that target.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
