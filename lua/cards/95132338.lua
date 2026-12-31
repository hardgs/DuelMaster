-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95132338, "Aqua Chorus", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If there are monsters with the same name on the field, increase the ATK and DEF of all of those monsters with the same name by 500 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
