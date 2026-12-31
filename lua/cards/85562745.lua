-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85562745, "Dark Room of Nightmare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time your opponent takes damage from a card effect, except \"Dark Room of Nightmare\", inflict 300 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
