-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2609443, "Chronomaly Vimana", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can target 1 face-up monster on the field and 1 Xyz Monster or \"Chronomaly\" monster in your GY; that monster on the field gains half the ATK of that monster in the GY (until the end of this turn), then attach that monster from the GY to this card as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "chronomaly" }, kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a monster effect (Quick Effect): You can detach 2 materials from this card; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
