-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65430834, "Jurassic Impact", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control 2 or more Dinosaur monsters and your LP is lower than your opponent's: Destroy as many monsters on the field as possible, and if you do, take 1000 damage for each monster destroyed, then inflict damage to your opponent, equal to the damage you took. Until the end of the next turn afte",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
