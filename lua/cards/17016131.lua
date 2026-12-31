-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17016131, "Pride of the Plunder Patroll", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your \"Plunder Patroll\" monster destroys an opponent's monster by battle: Draw 1 card. If you control a \"Plunder Patroll\" monster: You can send this face-up card from your field to the GY, then activate 1 of these effects; \u{25cf} Your opponent draws 1 card, then you look at their hand and send 1 monste",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Look at your opponent's Extra Deck and send 1 monster from it to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
