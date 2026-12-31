-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95697223, "Dragon's Fighting Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Dragon-Type monster you control that was Special Summoned this turn; for each monster your opponent currently controls that was Special Summoned this turn, it gains 1 additional attack during each Battle Phase this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
