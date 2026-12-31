-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42009836, "Fossil Dyna Pachycephalo", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is flipped face-up: Destroy all Special Summoned monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
