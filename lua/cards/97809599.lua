-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97809599, "Seal of the Ancients", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 Life Points. Pick up and see all face-down cards on your opponent's side of the field, then return them to their original positions. (The effects of the face-down cards are not activated.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
