-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30069398, "Wall of Ivy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Special Summon 1 \"Ivy Token\" (Plant-Type/EARTH/Level 1/ATK 0/DEF 0) in Defense Position to your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Ivy", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
    end,
  }
end)
