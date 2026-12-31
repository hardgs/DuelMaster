-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69584564, "Fragrance Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Plant-Type monster on the field; destroy that target, and if you do, draw 1 card, then if that card is a Plant-Type monster, you can reveal it and draw 1 more card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Plant", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
