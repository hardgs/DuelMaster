-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96765646, "Swing of Memories", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Normal Monster in your GY; Special Summon it, but destroy it during the End Phase of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
