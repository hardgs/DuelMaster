-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58288218, "Masked HERO Furnace", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; add 1 \"Mask Change\" or \"Polymerization\" from your Deck to your hand, then discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mask change", "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you Special Summon a non-FIRE \"HERO\" Fusion Monster(s) (except during the Damage Step): You can Special Summon this card from your GY (if it was there when the Summon resolved), or hand (even if not), but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
