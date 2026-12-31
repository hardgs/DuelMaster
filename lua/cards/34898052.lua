-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34898052, "Dragoroar", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 EARTH, 1 WATER, 1 FIRE, and 1 WIND monster from your Graveyard; shuffle 1 card on the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
