-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51987571, "Rockstone Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this attacking card is destroyed by battle and sent to the Graveyard, Special Summon 2 \"Rockstone Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Rockstone Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
