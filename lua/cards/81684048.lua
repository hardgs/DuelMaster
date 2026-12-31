-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81684048, "Pumpking the King of Grave Ghosts", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; Set 1 \"Call of the Haunted\" from your Deck or GY, and if you do, discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "call of the haunted" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 1 Level 6 Zombie monster from your Deck, except with 1950 ATK, also you cannot Special Summon from the hand or GY for the rest of this turn, except Zombie monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", level = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
