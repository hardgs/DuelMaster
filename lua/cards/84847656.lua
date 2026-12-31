-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84847656, "Telekinetic Shocker", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a Psychic-Type monster(s) on the field would be destroyed, you can pay 500 LP and destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
