-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63703130, "O - Oversoul", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 \"Elemental HERO\" Normal Monster in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "elemental hero" }, kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
