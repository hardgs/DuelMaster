-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97345699, "Vesper Girsu", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls 2 or more monsters than you do: They can send any number of monsters they control to the GY, after which you apply the following effect based on the number of monsters your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "0: Your LP becomes halved.", "1: Your opponent gains 2000 LP.", "2: Banish all cards in your opponent's hand face-up, until the End Phase.", "3+: Your opponent cannot activate monster effects this turn." }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 4 then
        kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" })
      end
    end,
  }
end)
