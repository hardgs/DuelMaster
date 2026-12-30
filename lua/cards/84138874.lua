-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84138874, "Volcanic Inferno", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "inflict 500 damage to your opponent, then, if you banished a \"Volcanic\" monster to activate this effect", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:activate{ description = "you can negate that effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
