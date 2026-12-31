-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78778375, "Frightfur Cruel Whale", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned: You can destroy 1 card on both players' fields.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can target 1 Fusion Monster you control; send 1 \"Frightfur\" card from your Deck or Extra Deck to the GY, except \"Frightfur Cruel Whale\", and if you do, the targeted monster gains ATK equal to half of its original ATK until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "frightfur" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
