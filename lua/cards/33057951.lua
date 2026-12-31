-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33057951, "Surface", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Level 3 or lower Fish, Sea Serpent, or Aqua monster in your GY; Special Summon it in face-up Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Sea Serpent", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
