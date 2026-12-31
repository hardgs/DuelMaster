-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70456282, "Assault Blackwing - Kunai the Drizzle", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by Tributing 1 \"Blackwing\" monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Synchro Monster you control, and declare a Level from 1 to 8; it becomes that Level until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
