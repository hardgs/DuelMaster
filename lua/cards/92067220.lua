-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92067220, "Joker's Straight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card, Special Summon 1 \"Queen's Knight\" from your Deck, add 1 \"King's Knight\" or \"Jack's Knight\" from your Deck to your hand, then, immediately after this effect resolves, you can Normal Summon 1 monster. You cannot Special Summon monsters from the Extra Deck for the rest of this turn, exc",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "queen's knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if this card is in your GY: You can target 1 LIGHT Warrior monster in your GY; shuffle it into the Deck, and if you do, add this card to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
