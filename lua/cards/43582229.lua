-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43582229, "Freezing Chains of the Ice Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can target 1 Level 4 or lower \"Ice Barrier\" monster in your GY; Special Summon it. While you control 3 or more \"Ice Barrier\" monsters, \"Ice Barrier\" monsters you control are unaffected by the activated effects of your opponent's monsters that were Special Summoned fr",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ice barrier" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
