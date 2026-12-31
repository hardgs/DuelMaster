-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12612470, "Procession of the Tea Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can move this card to an unused adjacent Main Monster Zone.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
