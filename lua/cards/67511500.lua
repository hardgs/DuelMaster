-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67511500, "Lady of D.", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Your opponent cannot target face-up Dragon-Type monsters you control for attacks. If this card on the field would be destroyed by battle or by a card effect, you can send 1 Dragon-Type monster from your hand to the Graveyard instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
