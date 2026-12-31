-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43642620, "Zombie Mammoth", function(c)
  c:ignition{
    range = { "grave" },
    description = "Destroy this card if you do not have a Zombie-Type monster in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
