-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63689843, "Attack and Receive", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 700 points of damage to your opponent's Life Points. Also, inflict 300 points of damage to your opponent's Life Points for each \"Attack and Receive\" card in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
