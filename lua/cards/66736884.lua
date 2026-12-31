-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66736884, "Keel, Shipwright Fur Hire", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can banish this card from your GY, and if you do, Special Summon 1 monster \"Fur Hire\" from your hand, then if your opponent controls a monster with the highest original ATK on the field (even if tied), you can Special Summon 1 more such monster.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
