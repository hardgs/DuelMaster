-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88406570, "Gouki Destroy Ogre", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can activate this effect; you cannot Special Summon monsters for the rest of this turn, except \"Gouki\" monsters, also, your opponent Special Summons 1 or 2 monsters from their GY, then, you Special Summon up to that many non-Link \"Gouki\" monsters from your GY to a Zone(s)",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
