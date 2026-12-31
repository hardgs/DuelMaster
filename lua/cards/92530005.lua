-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92530005, "Performage Ball Balancer", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send 1 \"Performage\" Pendulum Monster from your face-up Extra Deck to the GY, then you can increase this card's Pendulum Scale by that sent monster's.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "performage" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Performage\" monster: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate 1 of these effects; \u{25cf} Add 1 \"Performage\" Pendulum Monster from your Deck to your face-up Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 \"Performage\" Monster Card you control. When an opponent's Special Summ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "performage" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
    end,
  }
end)
