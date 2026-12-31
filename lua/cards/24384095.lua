-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24384095, "Kujakujaku", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is Tributed and sent to the Graveyard: You can add 1 Level 4 or lower WIND monster from your Deck or Graveyard to your hand, except \"Kujakujaku\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { attribute = "WIND", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
