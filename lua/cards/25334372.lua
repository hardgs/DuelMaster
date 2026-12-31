-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25334372, "Tsukumo Slash", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "attack_declared",
    description = "If a monster you control attacks a monster whose ATK is higher than itself during damage calculation: Your battling monster gains ATK equal to the difference between your LP and your opponent's, during that damage calculation only. You can only activate 1 \"Tsukumo Slash\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
