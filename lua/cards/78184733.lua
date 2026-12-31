-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78184733, "Command Performance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a \"Performapal\" monster: Change all face-up Attack Position monsters your opponent controls to Defense Position. Monsters changed to Defense Position by this effect cannot change their battle positions until the end of the next turn.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
