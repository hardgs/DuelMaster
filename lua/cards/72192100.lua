-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72192100, "Desrook Archfiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the result is 3, negate the effect and destroy the opponent's card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When a \"Terrorking Archfiend\" on your side of the field is destroyed and sent to the Graveyard, you can send this card from your hand to the Graveyard to Special Summon the \"Terrorking Archfiend\".",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "terrorking archfiend" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
