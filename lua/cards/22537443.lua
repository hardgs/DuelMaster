-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22537443, "Sebek's Blessing", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "attack_declared",
    description = "If your monster inflicts battle damage to your opponent by a direct attack: Gain the same amount of LP.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
