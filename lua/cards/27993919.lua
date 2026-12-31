-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27993919, "LaSolfachord Angelia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Tribute 1 \"Solfachord\" Pendulum Monster (even if face-down), and if you do, Special Summon 1 \"Solfachord\" Pendulum Monster from your Deck whose Pendulum Scale is 2 higher or 2 lower than that monster, except \"LaSolfachord Angelia\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "solfachord" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "solfachord", "lasolfachord angelia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
