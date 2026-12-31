-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53291093, "Mysterious Triangle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy 1 monster on the field with an A-Counter. Then, you can Special Summon 1 Level 4 \"Alien\" monster from your Deck. Destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "alien" }, kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
