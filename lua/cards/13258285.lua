-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13258285, "Ukiyoe-P.U.N.K. Sharakusai", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can pay 600 LP; immediately after this effect resolves, Synchro Summon 1 \"P.U.N.K.\" Synchro Monster using monsters you control as material.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
