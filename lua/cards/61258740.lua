-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61258740, "Sea Lord's Amulet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send this card to the Graveyard during your opponent's 3rd End Phase after activation. WATER monsters you control cannot be destroyed by your opponent's card effects.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
