-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40227329, "Go! - D/D/D Divine Zero King Rage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack, if your opponent's LP is 4000 or less: You can make this card gain ATK equal to your opponent's LP, until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other monster; apply 1 of these effects until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card can attack directly.", "Your opponent cannot activate cards or effects in the Spell & Trap Zones.", "Your opponent cannot activate card effects in their hand or GY." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
    end,
  }
end)
