-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78693036, "Juraishin, the Cursed Thunder God", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn (Quick Effect): You can pay 1500 LP and Tribute this card, then activate 1 of these effects; \u{25cf} Destroy all face-up monsters your opponent controls.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all face-up Spells and Traps your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
