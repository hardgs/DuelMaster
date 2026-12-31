-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72537897, "Obedience Schooled", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters: Special Summon 3 Level 2 or lower Beast-Type Effect Monsters with different names from your Deck. Their effects are negated, and they are destroyed during the End Phase. If you activate this card, you cannot Special Summon for the rest of this turn, except Beast-Type mons",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast", kind = "monster", levelMax = 2 }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
