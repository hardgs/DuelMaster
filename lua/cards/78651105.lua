-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78651105, "Beast King Barbaros", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Normal Summon/Set this card without Tributing, but its original ATK becomes 1900.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1900 })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 3 monsters to Tribute Summon (but not Set) this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 3 } } })
    end,
  }
end)
