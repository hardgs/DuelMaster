-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53639887, "Divine Temple of the Snake-Eye", function(c)
  c:continuous{ stat = { atk = 1100, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", attribute = "FIRE", level = 1 } } }) end, description = "Level 1 FIRE monsters you control gain 1100 ATK." }
  c:activate{ range = { "hand" }, description = "Special Summon it to your field.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spell" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
