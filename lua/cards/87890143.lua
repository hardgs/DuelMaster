-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87890143, "Generation Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control an Xyz Monster: Add 1 \"Xyz\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "xyz" }, isXyz = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
