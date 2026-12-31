-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26194151, "Necroid Synchro", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 1 Tuner and up to 2 non-Tuner monsters from your Graveyard, and if you do, Special Summon 1 \"Stardust\" Synchro Monster from your Extra Deck whose Level equals the total Levels of those banished monsters, but it has its effects negated. (This Special Summon is treated as a Synchro Summon.)",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster", nonTuner = true }, n = { min = 1, max = 2 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "banished" }, filter = { names = { "stardust" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
