-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87294988, "Chirubim\u{e9}, Princess of Autumn Leaves", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card in your possession is sent to your GY by your opponent's card: You can Special Summon 1 Plant monster from your Deck, except \"Chirubim\u{e9}, Princess of Autumn Leaves\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
