-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9365703, "Speed Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once per Battle Phase, if this card was Normal Summoned this turn (except during the Damage Step): You can make its ATK become double its original ATK, until the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
