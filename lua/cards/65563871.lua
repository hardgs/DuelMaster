-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65563871, "Sunvine Healer", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a \"Sunavalon\" Link Monster you control leaves the field by card effect: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can target 1 \"Sunavalon\" Link Monster on the field; gain LP equal to its Link Rating x 300.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "sunavalon" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
