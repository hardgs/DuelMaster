-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19763315, "An Unfortunate Report", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent conducts their next Battle Phase twice.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
