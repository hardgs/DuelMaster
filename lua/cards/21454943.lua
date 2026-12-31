-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21454943, "Psychic Commander", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When a Psychic-Type monster you control battles, during the Damage Step you can pay Life Points in multiples of 100 (max. 500) to have the monster it's battling lose that much ATK and DEF, until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
