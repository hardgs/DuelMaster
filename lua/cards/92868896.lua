-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92868896, "Dragunity Senatus", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Dragunity\" card; equip 1 Dragon \"Dragunity\" Tuner from your Deck to this card, also, you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Dragon monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "dragunity" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Dragunity\" card(s) you control would be destroyed by battle or card effect, you can destroy 1 \"Dragunity\" card equipped to this card, instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "dragunity" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
