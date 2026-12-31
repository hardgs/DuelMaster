-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86780027, "Solidarity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have only 1 original Type of monster in your Graveyard, all monsters you control with the same Type gain 800 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
