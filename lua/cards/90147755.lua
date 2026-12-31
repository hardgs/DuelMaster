-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90147755, "Lady Assailant of Flames", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Banish the top 3 cards of your Deck; inflict 800 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
