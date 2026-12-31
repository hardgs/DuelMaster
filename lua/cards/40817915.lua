-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40817915, "Kurivolt", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 Xyz Monster that has material; detach 1 material from it, and if you do, Special Summon 1 \"Kurivolt\" from your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kurivolt" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
