-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40012727, "Assault Slash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while you control an \"/Assault Mode\" monster. Destroy all face-up monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
