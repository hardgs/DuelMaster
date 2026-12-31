-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69320362, "Legendary Wind-Up Key", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Change all face-up \"Wind-Up\" monsters you control to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "wind-up" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
