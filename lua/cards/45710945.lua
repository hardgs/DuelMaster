-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45710945, "Galaxy-Eyes Tachyon Primal", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "If a Dragon Xyz Monster is on the field (Quick Effect): You can Special Summon this card from your hand to either field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: The owner of this card adds 1 \"Tachyon\" Spell/Trap from their Deck to their hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
