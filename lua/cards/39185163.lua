-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39185163, "Doomking Balerdroch", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase, if a face-up card is in a Field Zone and this card is in your GY: You can Special Summon this card in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, when a Zombie monster, except \"Doomking Balerdroch\", activates its effect (except during the Damage Step) (Quick Effect): You can apply 1 of these effects (but you cannot apply that same effect of \"Doomking Balerdroch\" again this turn).",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate that effect.", "Banish 1 monster from the field or GY." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
