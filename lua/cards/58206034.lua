-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58206034, "Dark Lucius LV8", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of \"Dark Lucius LV6\", banish your opponent's monsters destroyed by battle with this card, also negate their effects.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
