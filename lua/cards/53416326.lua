-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53416326, "Fairyant the Circular Sorcerer", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Insect or Plant monster is in either GY, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
