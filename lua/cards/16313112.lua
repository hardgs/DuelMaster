-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16313112, "Salamangreat Emerald Eagle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    description = "When this card is Ritual Summoned using \"Salamangreat Emerald Eagle\" you control: You can destroy all Special Summoned monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 \"Salamangreat\" Link Monster; this turn, this card gains this effect.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "salamangreat" }, kind = "monster", isLink = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "At the start of the Damage Step, if this card battles an opponent's monster: Des" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
