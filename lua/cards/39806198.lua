-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39806198, "Gimmick Puppet Magnet Doll", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster, and all monsters you control are face-up \"Gimmick Puppet\" monsters (min. 1), you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
