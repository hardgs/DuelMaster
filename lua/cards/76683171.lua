-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76683171, "Worm Ugly", function(c)
  c:ignition{
    range = { "grave" },
    description = "When you Tribute Summon a Reptile-Type \"Worm\" monster by Tributing this card, you can Special Summon this card from your Graveyard to your opponent's side of the field, in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
