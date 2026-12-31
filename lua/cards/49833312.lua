-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49833312, "Morphtronics, Scramble!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when your opponent declares a direct attack while you control no monsters. Negate that attack and Special Summon 1 \"Morphtronic\" monster from your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
