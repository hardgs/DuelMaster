-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46271408, "Sky Striker Maneuver - Scissors Cross", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "If you control no monsters in your Main Monster Zone: Target 1 Level 4 \"Sky Striker Ace\" monster in your GY; add it to your hand, or if you have 3 or more Spells in your GY, you can Special Summon it instead.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "sky striker ace" }, kind = "monster", level = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
