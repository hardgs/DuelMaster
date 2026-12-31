-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34334692, "Ritual Raven", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you Ritual Summon a DARK Ritual Monster, this 1 card can be used as the entire Tribute.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
