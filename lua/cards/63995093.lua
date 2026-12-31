-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63995093, "Machine Duplication", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Machine monster you control with 500 or less ATK; Special Summon up to 2 monsters from your Deck with the same name as that face-up monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Machine", kind = "monster", atkMax = 500 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
