-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38082437, "Morphtronic Telefon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} Attack Position: Once per turn, during your Main Phase: You can roll a six-sided die and gain LP equal to the result x 100, then you can Special Summon 1 \"Morphtronic\" monster from your GY with a Level equal to or lower than the result.\n\u{25cf} Defense Position: Once per turn, during your Main Phase: Yo",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { names = { "morphtronic" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
