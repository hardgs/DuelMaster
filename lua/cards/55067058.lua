-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55067058, "Number 19: Freezadon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if an Xyz Monster you control would activate an effect by detaching an Xyz Material(s), you can detach 1 Xyz Material from this card instead of 1 of those Xyz Materials.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
