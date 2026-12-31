-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17021204, "Mother Spider", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have only Insect-Type monsters in your Graveyard, you can send 2 face-up Defense Position monsters your opponent controls to the Graveyard and Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 2, max = 2 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
