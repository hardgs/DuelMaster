-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31467372, "Everliving Underworld Cannon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Zombie-Type monster is Special Summoned to your side of the field: Inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
