-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61441708, "Sacred Phoenix of Nephthys", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your next Standby Phase after this card was destroyed by a card effect and sent to the GY: Special Summon this card from the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you do: Destroy all Spells and Traps on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
