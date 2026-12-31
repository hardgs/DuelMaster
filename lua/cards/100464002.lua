-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100464002, "Black Shasta", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand and you control a Normal Monster or a Dinosaur monster: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect and sent to the GY: You can equip this card to 1 face-up monster on the field as an Equip Spell with these effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster loses 2400 ATK.", "If the equipped monster has 2500 or more original ATK, neither player can activa" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -2400, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      end
    end,
  }
end)
