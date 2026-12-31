-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9861795, "Mogmole", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card on the field is destroyed and sent to the Graveyard: You can Special Summon it from your Graveyard in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
