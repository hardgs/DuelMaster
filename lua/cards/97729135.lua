-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97729135, "Staring Contest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When you Special Summon a monster to the Extra Monster Zone: You can target 1 monster in your opponent's Main Monster Zone; move that target to their zone in the same column as that Extra Monster Zone monster. When your opponent Special Summons a monster to the Extra Monster Zone: You can target 1 m",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
