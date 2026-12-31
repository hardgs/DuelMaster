-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42664989, "Card of Sanctity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish all other cards you control and in your hand (min. 1 from each); draw until you have 2 cards in your hand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
