-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57062206, "Doitsu", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can equip this card to a \"Soitsu\" you control, OR unequip it to Special Summon this card in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "When equipped to a monster by this card's effect, that monster gains 2500 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 2500, dur = "end_turn" })
    end,
  }
end)
