-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19403423, "Time-Tearing Morganite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "For the rest of this Duel, apply the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You cannot activate monster effects in the hand.", "Draw 2 cards instead of 1 for your normal draw during your Draw Phase.", "You can conduct 2 Normal Summons/Sets per turn, not just 1. You can banish this " }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" })
      end
    end,
  }
end)
