-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44886582, "Super Duper Polymerization", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Pay 2000 LP, then target 1 Effect Monster on the field; Special Summon 1 monster from your Extra Deck, with the same Type and Attribute but a different Level (but negate its effects), then apply 1 of these effects. Neither player can activate cards or effects in response to this card's activation.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 Fusion Monster from your Extra Deck, using the Special Summoned ", "Send the Special Summoned monster to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
