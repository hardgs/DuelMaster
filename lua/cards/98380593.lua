-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98380593, "Supremacy Berry", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If your Life Points were lower than your opponent's when this card was activated, gain 2000 Life Points. If your Life Points were higher than your opponent's, you take 1000 damage.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 2000, who = "me" })
      kit.op(g, { op = "damage", n = 1000, who = "me" })
    end,
  }
end)
