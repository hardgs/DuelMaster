-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30450531, "Rite of Spirit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Gravekeeper's\" monster in your GY; Special Summon that target. This card's activation and effect are unaffected by \"Necrovalley\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gravekeeper's" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
