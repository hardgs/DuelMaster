-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21179143, "Reptilianne Spawn", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Remove from play 1 \"Reptilianne\" monster from your Graveyard. Special Summon 2 \"Reptilianne Tokens\" (Reptile-Type/EARTH/Level 1/ATK 0/DEF 0) to your side of the field.",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Reptilianne Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
