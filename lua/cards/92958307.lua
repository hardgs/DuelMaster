-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92958307, "Performapal Show Down", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target any number of face-up monsters your opponent controls, up to the number of face-up Spell Cards you control; change those monsters to face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "spelltrap", who = "opponent", filter = { kind = "spell", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
