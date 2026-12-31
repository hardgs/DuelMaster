-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83295594, "Steam Synchron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your opponent's Main Phase, you can: Immediately after this effect resolves, Synchro Summon using this card you control (this is a Quick Effect).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
