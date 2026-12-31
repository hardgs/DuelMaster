-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2665273, "Jormungandr, Generaider Boss of Eternity", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; each player draws 1 card, then each player that drew attaches 1 card from their hand or field to this card.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
