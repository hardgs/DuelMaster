-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29599813, "Purrely Pretty Memory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Each player gains 1000 LP, then you can apply the following effect.\n \u{25cf} Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from your Deck.\nA \"Purrely\" Xyz Monster that has this card as material gains the following effect.\n\u{25cf} Once per turn: You can send 1 other card you control t",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "purrely" }, kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
