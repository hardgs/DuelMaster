-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20773176, "Zefraxa, Flame Beast of the Nekroz", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is in your hand or Graveyard, if a face-up \"Nekroz\" or \"Zefra\" card(s), except \"Zefraxa, Flame Beast of the Nekroz\", is destroyed by battle or card effect while in your Monster Zone or Pendulum Zone: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
