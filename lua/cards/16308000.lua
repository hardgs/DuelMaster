-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16308000, "Solemn Authority", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by targeting 1 \"Aesir\" monster you control; it cannot be targeted by other card effects while this card is on the field. Send this card to the GY during your 2nd Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_be_targeted", dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
