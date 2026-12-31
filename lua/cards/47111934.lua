-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47111934, "Worm Yagan", function(c)
  c:ignition{
    range = { "grave" },
    description = "If the only monster you control is \"Worm Xex\", you can Special Summon this card from your Graveyard in face-down Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
