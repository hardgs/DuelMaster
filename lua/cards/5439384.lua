-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5439384, "Birth of the Prominence Flame", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 2 FIRE monsters (1 Tuner and 1 non-Tuner) with 200 DEF in your GY; banish both monsters, and if you do, Special Summon 1 FIRE Synchro Monster from your Extra Deck whose Level equals the total Levels of those monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "FIRE", kind = "monster", def = 200, nonTuner = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { attribute = "FIRE", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
