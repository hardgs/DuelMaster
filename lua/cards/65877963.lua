-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65877963, "Impcantation Chalislime", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can reveal this card in your hand; discard 1 card, and if you do, Special Summon 1 \"Impcantation\" monster from your Deck, also, during the End Phase, lose 2500 LP if you did not Special Summon a Ritual Monster this turn after you resolved this effect.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "impcantation" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can send 1 \"Impcantation\" card from your hand or face-up field to the GY, then target 1 monster your opponent controls; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
