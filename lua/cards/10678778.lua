-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10678778, "Aegaion the Sea Castrum", function(c)
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 random face-down monster from your opponent's Extra Deck, face-up, and if you do, this card's ATK becomes equal to the banished monster's.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card, then target 1 of your opponent's banished Fusion, Synchro, or Xyz Monsters; return it to the Extra Deck, and if you do, destroy 1 monster your opponent controls with the same monster card type (Fusion, Synchro, or Xyz).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "opponent", filter = { kind = "monster", isFusion = true, isSynchro = true, isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
