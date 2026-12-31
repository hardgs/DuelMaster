-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8529136, "Scrap Fist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Junk Warrior\" you control; if it battles an opponent's monster this turn while you control it, apply these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "junk warrior" }, race = "Warrior" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent cannot activate cards or effects until the end of the Damage Step.", "If it attacks a Defense Position monster, inflict piercing battle damage to your", "Double any battle damage your opponent takes.", "It cannot be destroyed by battle.", "Destroy the opponent's monster that battled it at the end of the Damage Step." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
      if opt == 4 then
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
      if opt == 5 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
