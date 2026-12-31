-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74440055, "Cactus Fighter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, Special Summon 1 \"Needle Token\" (Plant-Type/EARTH/Level 1/ATK 500/DEF 500) to your opponent's side of the field in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Needle", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
    end,
  }
end)
