-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38479725, "The Trojan Horse", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When Tribute Summoning an EARTH monster, you can treat this 1 monster as 2 Tributes.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
