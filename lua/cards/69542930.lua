-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69542930, "Dedication through Light and Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 \"Dark Magician\"; Special Summon 1 \"Dark Magician of Chaos\" from your hand, Deck, or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dark magician of chaos" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
