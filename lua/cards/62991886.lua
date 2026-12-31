-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62991886, "Unstable Evolution", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While your LP is lower than your opponent's, the equipped monster's original ATK becomes 2400. While your LP is higher, the equipped monster's original ATK becomes 1000.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 2400 })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1000 })
    end,
  }
end)
