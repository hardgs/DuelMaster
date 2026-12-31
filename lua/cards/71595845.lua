-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71595845, "Doll Happiness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Add 1 \"Grandpa Demetto\" or \"Box of Friends\" from your Deck to your hand. While you control \"Princess Cologne\", your opponent's monsters cannot target monsters with 0 ATK or DEF for attacks.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "grandpa demetto", "box of friends" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can destroy 1 monster in your hand or field, and if you do, send 1 \"Doll Monster\" card from your Deck to the GY, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "doll monster" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
