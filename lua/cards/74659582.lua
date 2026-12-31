-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74659582, "Sleipnir the Runick Mane", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase or your opponent's Battle Phase (Quick Effect): You can target 1 face-up monster your opponent controls; banish both that monster and this card until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is added from the Main Deck to your opponent's hand (except during the Damage Step): You can Special Summon 1 \"Runick Token\" (Fairy/LIGHT/Level 4/ATK 1500/DEF 1500) in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Runick", atk = 0, def = 0, level = 4, attribute = "LIGHT" })
    end,
  }
end)
