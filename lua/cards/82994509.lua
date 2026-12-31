-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82994509, "Horseytail", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, Special Summon 1 \"Horseytail Token\" (Plant-Type/WIND/Level 1/ATK 0/DEF 0) to your opponent's side of the field in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Horseytail", atk = 0, def = 0, level = 1, attribute = "WIND", pos = "defense" })
    end,
  }
end)
