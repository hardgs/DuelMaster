-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85121747, "Final Journey of the Soul", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate that effect, and if you do, Special Summon 1 monster from your opponent's GY to their field", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:activate{ description = "You can add it to your hand, then immediately after this effect resolves (except during the Damage Step)", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
