-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1637760, "Grand Horn of Heaven", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 3,
    description = "During your opponent's Main Phase, when they would Special Summon a monster(s): Negate the Summon, and if you do, destroy that monster, then your opponent draws 1 card, then end the Main Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
end)
