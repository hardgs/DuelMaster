-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9608555, "Salamangreat Blaze Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase, if this card has no material (Quick Effect): You can Special Summon from your Extra Deck, 1 \"Salamangreat\" Xyz Monster by using this face-up card you control as material.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned using \"Salamangreat Blaze Dragon\" as material: You can destroy 1 monster your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
