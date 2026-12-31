-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76539047, "Poison Fangs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a Beast-Type monster inflicts Battle Damage to your opponent, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
