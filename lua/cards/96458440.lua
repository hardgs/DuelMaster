-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96458440, "Legendary Black Belt", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to \"Chu-Ske the Mouse Fighter\", \"Monk Fighter\", or \"Master Monk\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "chu-ske the mouse fighter" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
