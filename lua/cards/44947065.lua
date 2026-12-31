-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44947065, "Burden of the Mighty", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each face-up monster your opponent controls loses 100 ATK x its own Level.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = -100, dur = "end_turn" })
    end,
  }
end)
