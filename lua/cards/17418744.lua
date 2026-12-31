-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17418744, "Photon Sanctuary", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 2 \"Photon Tokens\" (Thunder-Type/LIGHT/Level 4/ATK 2000/DEF 0) in Defense Position. These Tokens cannot attack or be used as Synchro Material Monsters. You cannot Summon other monsters the turn you activate this card, except for LIGHT monsters.",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Photon Tokens", atk = 0, def = 0, level = 4, attribute = "LIGHT", pos = "defense" })
    end,
  }
end)
