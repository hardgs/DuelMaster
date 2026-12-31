-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79409334, "Black Stego", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this Attack Position card is targeted for an attack: Change this card to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
