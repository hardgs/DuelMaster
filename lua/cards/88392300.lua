-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88392300, "Wattkinetic Puppeteer", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can send this card from your hand or field to the GY, then target 1 monster your opponent controls; move that target to another of their Main Monster Zones.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
