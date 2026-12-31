-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43708640, "Minoan Centaur", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card to Special Summon 2 Level 4 Beast-Warrior-Type Normal Monsters from your Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
