-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42352091, "Numeron Wall", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no cards, except \"Numeron Wall(s)\" (Quick Effect): You can send this card from your hand or field to the GY; activate 1 \"Numeron Network\" directly from your hand or Deck.",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you take battle damage: You can Special Summon this card from your hand, and if you do, end the Battle Phase after the Damage Step.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
