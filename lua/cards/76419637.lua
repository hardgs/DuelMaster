-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76419637, "CXyz Battleship Cherry Blossom", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's End Phase, if your opponent has more cards in their hand than you do: They discard 1 card.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can detach 1 Xyz Material from this card; inflict 300 damage to your opponen" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 300, who = "opponent" })
      end
    end,
  }
end)
