-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52711246, "Shiranui Squiresaga", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "You can have all monsters you control gain 300 ATK." }
  c:ignition{ range = { "monster" }, description = "You can destroy 1 Spell/Trap on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 1 } } }) end }
end)
