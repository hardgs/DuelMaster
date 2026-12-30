-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92901944, "Scrap Searcher", function(c)
  c:ignition{ range = { "grave" }, description = "you can Special Summon this card from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "destroy all face-up monsters you control, except \"Scrap\" monsters.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "scrap" }, exclude = "scrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
