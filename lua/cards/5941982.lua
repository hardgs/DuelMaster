-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5941982, "Scareclaw Alternative", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 3 \"Scareclaw\" monsters; for the rest of this turn, your opponent can only Special Summon monsters in Defense Position. During your turn: You can banish this card from your GY; inflict 100 damage to your opponent for each Defense Position monster on the field.",
    condition = function(g) return g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
