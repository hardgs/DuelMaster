-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86238081, "Odd-Eyes Raging Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 Level 7 Dragon-Type monsters\nIf you can Pendulum Summon Level 7, you can Pendulum Summon this face-up card in your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    mandatory = true,
    description = "If this card is Xyz Summoned using an Xyz Monster as Material, it gains these effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "It can make a second attack during each Battle Phase.", "Once per turn: You can detach 1 Xyz Material from it; destroy as many cards your" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      end
    end,
  }
end)
