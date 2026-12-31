-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34614289, "U.A. Blockbacker", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand) by returning 1 \"U.A.\" monster you control to the hand, except \"U.A.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent Special Summons a monster(s): You can change their battle positions, and if you do, negate their effects.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
