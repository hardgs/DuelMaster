-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(213326, "E - Emergency Call", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Elemental HERO\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
