-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57985393, "Broomy", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card and 1 monster in your hand; Special Summon 1 of the 2, and if you do, banish the other, also for the rest of this turn, you cannot Special Summon from the Extra Deck, except Synchro Monsters, and can only declare an attack with Synchro Monsters.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
