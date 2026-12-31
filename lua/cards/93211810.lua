-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93211810, "Sonic Boom", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your turn: Target 1 \"Mecha Phantom Beast\" monster on the field; this turn, its ATK becomes double its original ATK, it is unaffected by other Spell/Trap effects, also if it attacks a Defense Position monster, inflict piercing battle damage to your opponent. If this effect is applied to that m",
    condition = function(g) return g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "mecha phantom beast" }, race = "Beast", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
