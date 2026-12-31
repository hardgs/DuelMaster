-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7512044, "Gather Your Mind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Gather Your Mind\" card from your Deck to your hand. Your Deck is then shuffled.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gather your mind" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
