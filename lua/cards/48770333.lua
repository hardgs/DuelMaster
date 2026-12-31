-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48770333, "Thunder King, the Lightningstrike Kaiju", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) to your opponent's side of the field in Attack Position, by Tributing 1 monster they control.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a \"Kaiju\" monster, you can Special Summon this card (from your hand) in Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
