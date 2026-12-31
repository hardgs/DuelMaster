-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74725513, "Qebehsenuef, Protection of Horus", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control \"King's Sarcophagus\", you can Special Summon this card (from your GY).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
