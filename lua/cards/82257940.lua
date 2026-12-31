-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82257940, "Gift Exchange", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Both players banish 1 card from their Decks, face-down, and if they do, during the End Phase of this turn, both players add to their hands the card their opponent banished by this effect.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
