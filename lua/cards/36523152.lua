-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36523152, "Superheavy Samurai Big Waraji", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have no Spell/Trap Cards in your Graveyard, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
