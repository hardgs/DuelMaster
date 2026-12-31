-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96383838, "Tri-Wight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 3 Level 2 or lower Normal Monsters in your Graveyard; Special Summon them from the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", levelMax = 2 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
