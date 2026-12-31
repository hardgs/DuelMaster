-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69553552, "F.A. Winners", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"F.A.\" monster, this card cannot be destroyed by your opponent's card effects. When your \"F.A.\" monster whose Level is at least 5 higher than its original Level battles an opponent's monster and inflicts battle damage to them: You can banish 1 card from your hand, field, or GY. Winn",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
