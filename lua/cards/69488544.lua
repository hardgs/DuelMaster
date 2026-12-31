-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69488544, "Phoenix Gearfried", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} If your opponent activates a Spell Card: You can target 1 Gemini monster in your",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
