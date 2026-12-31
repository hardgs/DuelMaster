-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93294869, "Brotherhood of the Fire Fist - Wolf", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is flipped face-up: You can Set 1 \"Fire Formation\" Trap Card directly from your Deck, then, if this card was Flip Summoned, you can also Set 1 \"Fire Formation\" Spell Card directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "trap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
