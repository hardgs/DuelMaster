-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85475641, "Infernity Avenger", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "When a monster you control, except \"Infernity Avenger\", is destroyed by battle with an opponent's monster and sent to the Graveyard, while you have no cards in your hand, you can Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
