-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66235877, "Fiend Skull Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate any Trap effects that target this card on the field, and if you do, destroy that Trap Card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
