-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54860010, "Worm Prince", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle, you can add 1 Reptile-Type \"Worm\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "worm" }, race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Destroy this card during the End Phase if you do not control another Reptile-Type \"Worm\" monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
