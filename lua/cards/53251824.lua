-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53251824, "Raidraptor - Vanishing Lanius", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Normal or Special Summoned this turn: You can Special Summon 1 Level 4 or lower \"Raidraptor\" monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "raidraptor" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
