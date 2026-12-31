-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54878729, "Chronicle Sorceress", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can activate 1 of these effects based on the Attributes in your GY;\n\u{25cf} LIGHT: Send 1 \"Blue-Eyes White Dragon\" or 1 card that mentions it from your Deck to the GY, except \"Chronicle Sorceress\".\n\u{25cf} DARK: Send 1 \"Dark Magician\" or 1 card that mentions it from your Deck to the GY, except \"Chronicle So",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "blue-eyes white dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "dark magician" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
