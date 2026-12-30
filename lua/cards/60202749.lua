-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60202749, "Abyss-sphere", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Mermail\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "mermail" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
