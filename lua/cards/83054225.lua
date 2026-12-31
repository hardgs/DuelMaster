-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83054225, "Scramble!! Scramble!!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent's monsters on the field outnumber your non-Token monsters on the field: Tribute any number of \"Mecha Phantom Beast Tokens\"; Special Summon an equal number of \"Mecha Phantom Beast\" monsters from your Deck. Shuffle them into the Deck during the End Phase. Scramble!!\" per turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mecha phantom beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
