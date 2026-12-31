-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60399954, "Union Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up monster you control; add up the total ATK of all other face-up Attack Position monsters you currently control, then during the Battle Phase of this turn only, the monster gains that much ATK, but cannot inflict battle damage to your opponent, also other face-up Attack Position monst",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
