-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25484449, "Wind-Up Shark", function(c)
  c:ignition{
    range = { "hand" },
    description = "When a \"Wind-Up\" monster is Normal or Special Summoned to your side of the field: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Increase this card's Level by 1, until the End Phase.", "Reduce this card's Level by 1, until the End Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      end
    end,
  }
end)
