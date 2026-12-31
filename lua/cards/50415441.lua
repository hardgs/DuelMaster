-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50415441, "Mimighoul Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: If it is the Main Phase: Apply these effects in sequence.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent draws 1 card.", "Send 1 card from your hand to the GY.", "Give control of this card to your opponent." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "opponent" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "control", sel = { t = "self", n = { min = 1, max = 99, all = true } }, who = "opponent" })
      end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon this card from your hand to your opponent's field in face-down Defense Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can change 1 face-down monster on the field to face-up Attack or Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
