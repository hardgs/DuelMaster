-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85636437, "Edge of the Ring", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If your LP is lower than your opponent's: Target 1 face-up monster your opponent controls; inflict damage to your opponent equal to half of the original ATK of that monster, also, for the rest of this turn after this card resolves, your opponent takes no damage.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
