-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45796834, "Maha Vailo, Light of the Heavens", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_monster" }, description = "Your opponent cannot activate monster effects during the Battle Phase." }
  c:quick{ range = { "monster" }, speed = 2, description = "negate that effect.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects during the Battle Phase." }
end)
