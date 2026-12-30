-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93966624, "Spell Strider", function(c)
  c:ignition{ range = { "hand" }, description = "banish them, and if you do, Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spell", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
