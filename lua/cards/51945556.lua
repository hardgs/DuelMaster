-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51945556, "Zaborg the Thunder Monarch", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "If this card is Tribute Summoned: Target 1 monster on the field; destroy that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
