-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69196160, "Thunder Crash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all monsters you control, and if you do, inflict 300 damage to your opponent for each monster destroyed.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
