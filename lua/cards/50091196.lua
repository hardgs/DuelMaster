-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50091196, "Formula Synchron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, during your opponent's Main Phase, you can (Quick Effect): Immediately after this effect resolves, Synchro Summon using this card you control.",
    condition = function(g) return ((not g.isMyTurn) and g.isMainPhase) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
