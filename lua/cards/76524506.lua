-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76524506, "Garden Rose Flora", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 card in the Field Zone; destroy it, then Special Summon to its controller's field, 1 \"Rose Token\" (Plant/DARK/Level 2/ATK 800/DEF 800) in Attack Position, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "to its controller's field, 1 \"Rose", atk = 0, def = 0, level = 2, attribute = "DARK" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, during your opponent's Main Phase, you can (Quick Effect): Immediately after this effect resolves, Synchro Summon using this card you control.",
    condition = function(g) return ((not g.isMyTurn) and g.isMainPhase) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
