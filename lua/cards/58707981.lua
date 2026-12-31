-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58707981, "Disablaster the Negation Fortress", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If there is a column with no cards, you can Special Summon this card (from your hand) to your zone in that column.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
