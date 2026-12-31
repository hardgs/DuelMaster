-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62034800, "Infinitrack Anchor Drill", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 EARTH Machine monster from your hand in Defense Position, except \"Infinitrack Anchor Drill\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other Machine monster you control; the Levels of both that monster and this card become the combined original Levels of those 2 monsters, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Machine", kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
