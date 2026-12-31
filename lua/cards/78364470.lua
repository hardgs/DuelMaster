-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78364470, "Constellar Pollux", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "During the turn this card was Normal Summoned, you can Normal Summon 1 \"Constellar\" monster in addition to your Normal Summon/Set. (You can only gain this effect once per turn.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
