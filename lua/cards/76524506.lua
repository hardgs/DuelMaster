-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76524506, "Garden Rose Flora", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it, then Special Summon to its controller's field, 1 \"Rose Token\" (Plant/DARK/Level 2/ATK 800/DEF 800) in Attack Position, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Synchro Monsters.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
