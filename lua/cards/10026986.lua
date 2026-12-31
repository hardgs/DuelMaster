-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10026986, "Worm King", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 Reptile-Type \"Worm\" monster to select 1 card your opponent controls, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "worm" }, race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
