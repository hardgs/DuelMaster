-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26956670, "Release from Stone", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 of your removed from play Rock-Type monsters, and Special Summon it.",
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
