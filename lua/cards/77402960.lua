-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77402960, "Numeron Calling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If \"Numeron Network\" is in your Field Zone and you control no monsters: Special Summon up to 4 \"Numeron Gate\" Xyz Monsters with different names from your Extra Deck, but banish them during the End Phase, also you can only Normal or Special Summon once for the rest of this turn.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "numeron gate" }, kind = "monster", isXyz = true }, n = { min = 4, max = 4 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
