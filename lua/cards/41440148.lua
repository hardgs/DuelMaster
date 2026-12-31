-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41440148, "Performapal Hip Hippo", function(c)
  c:ignition{
    range = { "monster" },
    description = "After you Normal Summon this card, you can Tribute Summon 1 Level 7 or higher monster in face-up Attack Position during your Main Phase this turn, in addition to your Normal Summon/Set.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", levelMin = 7, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
