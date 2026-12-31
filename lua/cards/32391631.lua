-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32391631, "Savage Colosseum", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During each End Phase: Destroy all face-up Attack Position monsters the turn player controls, that did not declare an attack.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
