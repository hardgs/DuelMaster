-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99890852, "Trickstar Bouquet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Trickstar\" monster you control and 1 face-up monster on the field; return that \"Trickstar\" monster to the hand, and if you do, the other monster gains ATK equal to the original ATK of the returned monster, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "trickstar" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "trickstar" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
