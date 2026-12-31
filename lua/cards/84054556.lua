-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84054556, "DoomZ Command \"A.D.R.A.S.T.E.I.A.\"", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can destroy the equipped monster, and if you do, Special Summon 1 \"DoomZ\" monster in Defense Position, except the destroyed monster, from your hand, GY, or banishment.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "doomz" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is in your GY: You can target 1 face-up monster you control; equip it with this card, then take damage equal to the equipped monster's Level/Rank x 100.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
