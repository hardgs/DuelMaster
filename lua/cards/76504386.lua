-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76504386, "Number 39: Utopia, Emissary of Light", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, except with a \"Number\" monster.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can detach 1 material from this card, then target 1 monster you control; the first time it would be destroyed by battle or card effect this turn, it is not destroyed.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When the second attack of each turn is declared: You can make this card gain 2500 ATK, and if you do, it gains this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card destroys a monster by battle and sends it to the GY: You can Spec" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
