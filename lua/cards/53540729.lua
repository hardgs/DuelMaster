-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53540729, "Wind-Up Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 face-up \"Wind-Up\" monster you control; increase its Level by 1 and its ATK by 600, until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "wind-up" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
