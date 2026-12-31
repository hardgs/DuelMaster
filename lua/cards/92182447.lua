-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92182447, "Mischief of the Time Goddess", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Neither player can activate cards or effects in response to this card's activation. Cannot be activated as Chain Link 2 or higher. At the end of your Battle Phase, if all monsters you control are \"Valkyrie\" monsters (min. 1): Send this card to the GY, also, immediately after this effect resolves, sk",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
