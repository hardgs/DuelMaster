-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43530283, "Hourglass of Courage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Flip Summoned, its original ATK and DEF are halved until the End Phase of your next turn. After that, the original ATK and DEF are doubled.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
