-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99075257, "D - Time", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a face-up \"Elemental HERO\" monster you control leaves the field: Add 1 \"Destiny HERO\" monster from your Deck to your hand whose Level is less than or equal to that \"Elemental HERO\" monster's original Level.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
