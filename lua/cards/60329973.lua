-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60329973, "Chaos Phantasm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 of your banished LIGHT Tuners and 1 of your banished Level 8 or lower DARK non-Tuners; return both to the GY, then Special Summon 1 LIGHT or DARK Synchro Monster from your Extra Deck whose Level equals the total Levels of those returned monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { attribute = "LIGHT", levelMax = 8, nonTuner = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { attribute = "LIGHT", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
