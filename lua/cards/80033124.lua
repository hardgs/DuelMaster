-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80033124, "Cyberdark Impact!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 \"Cyberdark Dragon\" from your Extra Deck, by returning 1 each of \"Cyberdark Horn\", \"Cyberdark Edge\", and \"Cyberdark Keel\" from your hand, GY, and/or anywhere on your field, to the Deck, as Fusion Material.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
