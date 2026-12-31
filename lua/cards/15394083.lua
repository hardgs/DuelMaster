-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15394083, "Tanngrisnir of the Nordic Beasts", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle and sent to the GY: Special Summon 2 \"Nordic Beast Tokens\" (Beast/EARTH/Level 3/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Nordic Beast Tokens", atk = 0, def = 0, level = 3, attribute = "EARTH" })
    end,
  }
end)
