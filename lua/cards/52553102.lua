-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52553102, "Jurrac Astero", function(c)
  c:trigger{ range = { "monster" }, description = "negate the Summon", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:quick{ range = { "monster" }, description = "Special Summon 1 \"Jurrac Meteor\" from your Extra Deck (this is treated as a Synchro Summon).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "jurrac meteor" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
