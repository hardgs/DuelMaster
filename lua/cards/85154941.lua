-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85154941, "Duke Archfiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 face-up monster you control that has a Level; send 1 \"Archfiend\" monster from your Deck to the GY, except \"Duke Archfiend\", and if you do, increase that monster's Level by the Level of the sent monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "archfiend" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When your Ritual Monster is destroyed by battle while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
