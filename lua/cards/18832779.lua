-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18832779, "Plunder Patrollship Lys", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Special Summon 1 \"Plunder Patroll\" Monster Card from your hand or face-up Spell & Trap Zone.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "plunder patroll" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect (Quick Effect): You can discard 1 \"Plunder Patroll\" card; negate the activation, and if you do, destroy it, then if this card is equipped with a \"Plunder Patroll\" card, you can add 1 \"Plunder Patroll\" card from your Deck to your hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "plunder patroll" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "plunder patroll" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
