-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69448290, "Mist Valley Thunderbird", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up card on the field returns to the hand, Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
