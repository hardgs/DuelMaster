-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61840587, "Portable Battery Pack", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 2 \"Batteryman\" monsters from your Graveyard and Special Summon them in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is removed from the field, destroy those monsters. When both of those monsters have been removed from the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
