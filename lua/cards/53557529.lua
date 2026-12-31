-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53557529, "Whirlwind Fur Hire", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters: Special Summon 1 Level 4 or lower monster \"Fur Hire\" from your Deck, then if your opponent controls 2 or more monsters, you can Special Summon 1 monster \"Fur Hire\" from your Deck, also for the rest of this turn, you cannot Special Summon, except monsters \"Fur Hire\". If yo",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fur hire" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
