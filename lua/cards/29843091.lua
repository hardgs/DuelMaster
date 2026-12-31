-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29843091, "Ojama Trio", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon 3 \"Ojama Tokens\" (Beast-Type/LIGHT/Level 2/ATK 0/DEF 1000) to your opponent's field in Defense Position. They cannot be Tributed for a Tribute Summon, and each time 1 is destroyed, its controller takes 300 damage.",
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Ojama Tokens", atk = 0, def = 0, level = 2, attribute = "LIGHT", pos = "defense" })
    end,
  }
end)
