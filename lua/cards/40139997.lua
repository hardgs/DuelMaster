-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40139997, "Ruddy Rose Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can banish all cards from the GYs, then, if this card was Synchro Summoned using \"Black Rose Dragon\" or a Plant Synchro Monster as material, you can destroy all other cards on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that would destroy a card(s) (Quick Effect): You can Tribute this card; negate the activation, then you can Special Summon 1 \"Black Rose Dragon\" from your Extra Deck or GY.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "black rose dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
