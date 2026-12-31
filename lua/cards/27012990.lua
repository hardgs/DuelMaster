-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27012990, "Marincess Cascade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish any number of \"Marincess\" Link Monsters you control (until your next Standby Phase), then target 1 face-up monster on the field; it gains ATK equal to the total Link Rating of the monsters banished to activate this card x 300, until the end of this turn. If you control a Link-3 or higher \"Mar",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
