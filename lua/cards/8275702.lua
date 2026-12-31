-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8275702, "Crystal Promise", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 \"Crystal Beast\" card in your Spell & Trap Card Zone; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "crystal beast" }, race = "Beast", kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
