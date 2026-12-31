-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69389481, "Soul Union", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up monster on the field and 1 \"Elemental HERO\" monster in your GY; that target on the field gains ATK equal to the other target's ATK (until the end of this turn), then if you have an \"Elemental HERO\" Normal Monster in your field or GY (except during the Damage Step), you can Fusion Su",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "elemental hero" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "elemental hero" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
