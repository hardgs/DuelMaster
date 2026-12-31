-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22180094, "S-Force Rappa Chiyomaru", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each of your opponent's monsters in the same column as one of your \"S-Force\" monsters can only target that monster for attacks.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"S-Force\" card from your hand; return this card to the hand, and if you do, Special Summon 1 \"S-Force\" monster from your Deck in Defense Position, except \"S-Force Rappa Chiyomaru\".",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "s-force" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
