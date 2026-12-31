-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53323475, "Puppet Shark", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Detach 1 material from a monster on either field, and if you do, excavate the top 4 cards of your Deck, choose 1 of them, and apply the appropriate effect based on its card type, also place the rest on top of the Deck in the same order.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster/Spell: Add it to your hand.", "Trap: Set it. It can be activated this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
