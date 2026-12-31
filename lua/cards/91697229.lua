-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91697229, "Fenrir the Nordic Wolf", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase 2, if an \"Aesir\" monster is on the field, you can Special Summon this card (from your hand) to your opponent's side of the field in Defense Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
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
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "At the start of your Battle Phase: Change all Defense Position monsters you control to face-up Attack Position.",
    condition = function(g) return (g.phase == "battle" or ("battle" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
