-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54306223, "Venom Swamp", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During each player's End Phase: Place 1 Venom Counter on each face-up monster, except \"Venom\" monsters. Monsters lose 500 ATK for each Venom Counter on them. Destroy a monster if its ATK becomes 0 by this effect.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Venom", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
