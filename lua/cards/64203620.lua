-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64203620, "Jormungardr the Nordic Serpent", function(c)
  c:ignition{
    range = { "hand" },
    description = "If an \"Aesir\" monster is on the field, you can Special Summon this card (from your hand) to your opponent's side of the field in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If an \"Aesir\" monster is not on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
