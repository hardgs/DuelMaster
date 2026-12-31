-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74029853, "Golden Bamboo Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"Bamboo Sword\" Equip Spell: Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
