-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22539270, "Scrap Lube", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 \"Scrap\" monster in your Graveyard. Special Summon that monster from the Graveyard. Its effects are negated.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is removed from the field, destroy that monster. When that monster is removed from the field, destroy this card. You cannot conduct your Battle Phase the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
