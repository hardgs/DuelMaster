-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31709826, "Revival Jam", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can pay 1000 Life Points; Special Summon it in face-up Defense Position during your next turn's Standby Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
