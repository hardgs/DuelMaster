-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35486099, "Crystal Blessing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target up to 2 \"Crystal Beast\" monsters in your Graveyard; place those targets face-up in your Spell & Trap Card Zone as Continuous Spell Cards.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
