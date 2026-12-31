-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8540986, "Veidos the Dragon of Endless Darkness", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects, also your opponent cannot target it with monster effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can destroy all Spells and Traps your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect on the field (Quick Effect): You can send 1 face-up \"Ashened\" card you control to the GY; destroy that card.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "ashened" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
