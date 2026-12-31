-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86516889, "Ghostrick Scare", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target any number of face-down Defense Position monsters you control; change them to face-up Defense Position, count the number of \"Ghostrick\" monsters among them, and if you do, change up to that many face-up monsters your opponent controls to face-down Defense Position (min. 1).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "monster", who = "me", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
