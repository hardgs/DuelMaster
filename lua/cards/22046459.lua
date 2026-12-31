-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22046459, "Megamorph", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While your LP is lower than your opponent's, the equipped monster's ATK becomes double its original ATK. While your LP is higher, the equipped monster's ATK becomes half its original ATK.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
