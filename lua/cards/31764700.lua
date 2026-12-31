-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31764700, "Yubel - The Ultimate Nightmare", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this face-up Attack Position card battles an opponent's monster: Inflict damage equal to that monster's ATK to your opponent, also destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
