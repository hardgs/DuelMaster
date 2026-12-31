-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21702241, "Vengeful Servant", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "When control of the equipped monster changes, inflict damage equal to its original ATK to its new controller.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
