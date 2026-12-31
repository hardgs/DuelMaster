-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14983497, "Mist Valley Baby Roc", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is sent directly from the hand to the Graveyard, you can Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
