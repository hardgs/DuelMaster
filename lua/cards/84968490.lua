-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84968490, "Needlebug Nest", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send the top 5 cards of your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 5 })
    end,
  }
end)
