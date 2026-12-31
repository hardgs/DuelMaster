-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48411996, "Jurrac Stauriko", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle: Special Summon 2 \"Jurrac Tokens\" (Dinosaur/FIRE/Level 1/ATK 0/DEF 0) in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Jurrac Tokens", atk = 0, def = 0, level = 1, attribute = "FIRE", pos = "defense" })
    end,
  }
end)
