-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36499284, "Fire Formation - Yoko", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, destroy that card.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:continuous{ stat = { atk = 100, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Beast-Warrior" } } }) end, description = "All Beast-Warrior monsters you control gain 100 ATK." }
end)
