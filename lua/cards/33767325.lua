-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33767325, "Meteor of Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If your opponent's Life Points are higher than 3000: Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
