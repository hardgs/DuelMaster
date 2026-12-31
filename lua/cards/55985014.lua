-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55985014, "Miracle Kids", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster your opponent controls; that target loses 400 ATK for each \"Hero Kid\" in your Graveyard, until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -400, dur = "end_turn" })
    end,
  }
end)
