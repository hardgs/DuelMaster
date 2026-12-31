-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32437102, "Dragonic Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be used to equip Warrior-Type monsters. The equipped monster is treated as Dragon-Type and increases the ATK and DEF of the equipped monster by 500 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
