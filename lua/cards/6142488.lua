-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6142488, "Fluffal Mouse", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can Special Summon up to 2 copies of \"Fluffal Mouse\" from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fluffal mouse" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
