-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11373345, "Proof of Powerlessness", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while you control a face-up Level 7 or higher monster. Destroy all face-up Level 5 or lower monsters your opponent controls. Monsters you control cannot attack this turn.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", levelMax = 5, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
