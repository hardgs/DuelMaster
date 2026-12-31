-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54239282, "Old Mind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Look at 1 random card in your opponent's hand, then apply 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard both that opponent's card and 1 card from your hand of the same type (Mo", "Lose 1000 LP." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
