-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31986288, "Regenerating Rose", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can Special Summon 2 \"Regenerating Rose Tokens\" (Plant-Type/DARK/Level 3/ATK 1200/DEF 1200).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Regenerating Rose Tokens", atk = 0, def = 0, level = 3, attribute = "DARK" })
    end,
  }
end)
