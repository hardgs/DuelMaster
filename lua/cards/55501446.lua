-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55501446, "Lightserpent", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is sent from the hand to your Graveyard: You can Special Summon it from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
