-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45282603, "Saambell the Summoner", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase: You can Special Summon 1 monster from your hand with the same Level as this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
