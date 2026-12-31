-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60619435, "Giant Ballgame", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase, if this card was activated this turn: You can Special Summon 1 Level 6 or lower Insect monster from your GY. You can reveal 1 Insect monster in your hand, then target 1 face-up monster your opponent controls, and 1 Insect monster you control with less ATK than the revealed mo",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { race = "Insect", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
