-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5230799, "Magical Musketeer Kidbrave", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Spell/Trap Card is activated in this card's column: You can discard 1 \"Magical Musket\" card; draw 2 cards.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "magical musket" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
