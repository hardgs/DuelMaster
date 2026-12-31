-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23068051, "Waterfall of Dragon Souls", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of these effects; \u{25cf} Add 1 Wyrm monster from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send any number of Wyrm monsters from your hand and/or face-up from your field t" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Wyrm", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
