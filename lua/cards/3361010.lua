-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3361010, "Kitsuni Kitsunebi", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent has a FIRE monster on their field or in their GY, while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
