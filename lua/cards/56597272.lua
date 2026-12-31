-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56597272, "Cloudian - Sheep Cloud", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, Special Summon 2 \"Cloudian Tokens\" (Fairy-Type/WATER/Level 1/ATK 0/DEF 0) in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Cloudian Tokens", atk = 0, def = 0, level = 1, attribute = "WATER", pos = "defense" })
    end,
  }
end)
