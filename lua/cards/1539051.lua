-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1539051, "Space Gift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw 1 card for each different \"Neo-Spacian\" name on the monsters you control.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
