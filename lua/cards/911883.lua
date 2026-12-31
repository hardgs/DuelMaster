-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(911883, "Unexpected Dai", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters: Special Summon 1 Level 4 or lower Normal Monster from the Deck.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
