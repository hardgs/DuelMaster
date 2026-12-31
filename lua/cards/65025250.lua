-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65025250, "Yosenju Shinchu L", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If a \"Yosenju\" monster(s) you control would be destroyed by battle or card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: Change it to Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
