-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69852487, "Astraltopia", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Xyz Monster(s) is on the field: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 other card from your hand or field to the GY; add 1 \"Xyz\", \"Onomat\", \"Zexal\", or \"Number\" Spell/Trap, from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "xyz", "onomat", "zexal", "number" }, kind = "spelltrap", isXyz = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
