-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78864369, "Soul Reversal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Return 1 Flip Effect Monster from your Graveyard to the top of your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
