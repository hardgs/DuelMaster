-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87497553, "Crusadia Testament", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent cannot activate cards or effects in response to the activation of ", "After damage calculation, if your \"Crusadia\" Link Monster destroys an opponent's" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
    end,
  }
end)
