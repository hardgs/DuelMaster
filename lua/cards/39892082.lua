-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39892082, "Balloon Lizard", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed, inflict damage to the controller of the card that destroyed it equal to the number of counters X 400 points.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
