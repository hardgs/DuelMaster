-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(847217, "Orichalcos Sword of Sealing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster's effects are negated. If you control a card in your Field Zone: You can target 1 Effect Monster you control; that Effect Monster gains this effect until the end of your opponent's turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn (Quick Effect): You can send 1 card from your hand to the GY, then" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
