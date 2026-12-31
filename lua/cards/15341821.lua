-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15341821, "Dandylion", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: Special Summon 2 \"Fluff Tokens\" (Plant-Type/WIND/Level 1/ATK 0/DEF 0) in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Fluff Tokens", atk = 0, def = 0, level = 1, attribute = "WIND", pos = "defense" })
    end,
  }
end)
