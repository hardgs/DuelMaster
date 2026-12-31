-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10000, "Ten Thousand Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned by Tributing monsters you control whose combined ATK & DEF is 10,000 or more. If Summoned this way, the ATK/DEF of this card becomes 10,000.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "def", value = 10 })
    end,
  }
end)
