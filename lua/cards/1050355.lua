-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1050355, "Dream Mirror of Terror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can banish this card; activate 1 \"Dream Mirror of Joy\" directly from your hand or Deck. Each time your opponent Special Summons a monster(s), inflict 300 damage to your opponent. This effect is only applied while you control a DARK \"Dream Mirror\" monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
