-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51562916, "Big Wave Small Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all face-up WATER monsters you control, then you can Special Summon WATER monsters from your hand, up to the number of monsters destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
