-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24658418, "Galaxy Tyranno", function(c)
  c:ignition{
    range = { "hand" },
    description = "When a \"Galaxy\" monster you control is targeted for an attack: You can Special Summon this card from your hand in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When Summoned this way, you can: Immediately after this effect resolves, Xyz Summon 1 \"Galaxy\" Xyz Monster, using only \"Galaxy\" monsters you control.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "galaxy" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { names = { "galaxy" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
