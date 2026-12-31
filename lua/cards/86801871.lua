-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86801871, "Cobra Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Special Summon 1 \"Poisonous Snake Token\" (Reptile-Type/EARTH/3 Stars/ATK 1200/DEF 1200).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Poisonous Snake", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When the \"Poisonous Snake Token\" is destroyed as a result of battle, inflict 500 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
