-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16898077, "Flying Fortress SKY FIRE", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can send 1 card from your hand to the Graveyard to destroy 1 card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Once during each of your opponent's turns, you can activate 1 of the following effects: \u{25cf} When your opponent Normal Summons or Special Summons a monster, destroy it and inflict 800 damage to your opponent.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When your opponent Sets a card, destroy it and inflict 800 damage to your oppone" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
