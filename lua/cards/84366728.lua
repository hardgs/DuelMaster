-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84366728, "Vanguard of the Underground Emperor", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is sent from the hand to the GY, while this card is in your GY (except during the Damage Step): You can Special Summon this card, but place it on the bottom of the Deck when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
