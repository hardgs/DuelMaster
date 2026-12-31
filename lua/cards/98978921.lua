-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98978921, "Link Spider", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 Level 4 or lower Normal Monster from your hand to your zone this card points to.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
