-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94568601, "Tyrant Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "During your Battle Phase, if your opponent controls a monster after this card's first attack, this card can make a second attack.",
    props = { "attack_twice" },
  }
  c:ignition{
    range = { "monster" },
    description = "Negate any Trap effects that target this card on the field, and if you do, destroy that Trap.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
