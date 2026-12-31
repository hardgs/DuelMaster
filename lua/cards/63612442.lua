-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63612442, "X-Saber Souza", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 \"X-Saber\" monster, then choose 1 of these effects; this card gains that effect until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "x-saber" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "At the start of the Damage Step, if this card battles an opponent's monster: Des", "This card cannot be destroyed by Trap effects." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
