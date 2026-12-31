-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36629635, "Dandy Whitelion", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the hand or field to the GY: You can Special Summon 3 \"White Fluff Tokens\" (Plant/WIND/Level 1/ATK 0/DEF 0) in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "White Fluff Tokens", atk = 0, def = 0, level = 1, attribute = "WIND", pos = "defense" })
    end,
  }
end)
