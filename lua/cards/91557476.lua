-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91557476, "Sunvine Thrasher", function(c)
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
    description = "If this card is Special Summoned: You can target 1 \"Sunavalon\" Link Monster on the field; this card gains ATK equal to that monster's Link Rating x 800.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "sunavalon" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the GY: You can Special Summon that monster to your zone a Link Monster points to, but negate its effects.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
