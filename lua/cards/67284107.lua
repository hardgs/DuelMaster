-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67284107, "Scapeghost", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can Special Summon any number of \"Black Sheep Tokens\" (Zombie/DARK/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "any number of \"Black Sheep Tokens", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
