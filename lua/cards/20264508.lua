-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20264508, "Thunder Short", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inflict 400 damage to your opponent for each monster they control.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
