-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24025620, "Twin-Shield Defender", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card you control is destroyed by battle and sent to your Graveyard, you can halve the current ATK of 1 face-up monster your opponent controls, until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
