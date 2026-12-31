-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87210505, "Knight's Title", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 face-up \"Dark Magician\"; Special Summon 1 \"Dark Magician Knight\" from your hand, Deck or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dark magician knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
