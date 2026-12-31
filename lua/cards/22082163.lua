-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22082163, "Amazoness Willpower", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 \"Amazoness\" monster in your Graveyard and Special Summon it in Attack Position. It cannot change its battle position and must attack if able.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is removed from the field, destroy that monster. When that monster is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
