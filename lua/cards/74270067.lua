-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74270067, "Pikeru's Circle of Enchantment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Damage to you from card effects becomes 0 until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
