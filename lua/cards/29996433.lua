-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29996433, "Dinowrestler Capoeiraptor", function(c)
  c:trigger{ range = { "monster" }, description = "change it to Defense Position at the end of the Damage Step.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Dinowrestler Capoeiraptor\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dinowrestler capoeiraptor" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
