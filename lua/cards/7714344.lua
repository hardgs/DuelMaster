-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7714344, "Performapal Uni", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Normal or Special Summoned this turn: You can Special Summon 1 Level 3 or lower \"Performapal\" monster from your hand in Attack Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "performapal" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "During your opponent's turn: You can banish 1 \"Performapal\" monster, except \"Performapal Uni\", and this card from your Graveyard; the next time you would take battle damage this turn, you do not (this is a Quick Effect).",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
