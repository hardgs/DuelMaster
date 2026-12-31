-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94423983, "Simul Archfiends", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Simul Archfiends",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "This turn, neither player can Special Summon monsters with the same card types (Ritual, Fusion, Synchro, Xyz, or Link) they already control. If you do not control 2 or more of the same card types (Ritual, Fusion, Synchro, Xyz, or Link), all Ritual, Fusion, Synchro, Xyz, and Link Monsters you current",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isFusion = true, isSynchro = true, isXyz = true, isLink = true, isRitual = true }, t, g) end,
  }
end)
