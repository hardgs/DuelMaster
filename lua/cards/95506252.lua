-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95506252, "Black Jack the Shadow-Armored Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "If the total Levels of the monsters equipped to this card is greater than 21, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
