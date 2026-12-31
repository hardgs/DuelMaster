-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37007105, "Cybersal Cyclone", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 Link Monster your opponent controls; banish 1 monster from your GY that has the same Link Rating as that monster, and if you do, destroy that monster, then, if the original Type of the monster you banished was Cyberse, you can destroy 1 face-up card in your opponent's Spell & Trap Zone.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
