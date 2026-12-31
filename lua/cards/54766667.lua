-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54766667, "Light Effigy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you Tribute Summon a LIGHT Normal Monster, you can treat this 1 monster as 2 Tributes.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "LIGHT", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
