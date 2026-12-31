-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50546029, "G Golem Dignified Trilithon", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per battle, if this card battles an opponent's monster, before damage calculation (Quick Effect): You can send 1 EARTH monster from your hand to the GY; until the end of this turn, that opponent's monster loses 200 ATK, also negate its effects.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { attribute = "EARTH", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -200, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect that targets a Link Monster(s) you control (Quick Effect): You can negate that effect, and if you do, destroy that card.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
