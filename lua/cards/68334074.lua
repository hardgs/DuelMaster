-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68334074, "Miracle Restoring", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove 2 Spell Counters from your side of the field, then target 1 \"Dark Magician\" or \"Buster Blader\" in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dark magician", "buster blader" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
