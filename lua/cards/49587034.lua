-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49587034, "Lightforce Sword", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 1 random card from your opponent's hand, face-down. During your opponent's 4th Standby Phase after this card's activation, return that card to their hand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
