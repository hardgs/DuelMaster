-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27132350, "Fire Sorcerer", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Randomly select 2 cards from your hand and remove them from play to inflict 800 points of damage to your opponent's Life Points.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
