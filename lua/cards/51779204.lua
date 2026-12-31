-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51779204, "Absolute Powerforce", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Red Dragon Archfiend\" you control; if it battles an opponent's monster this turn while you control it, apply these effects until the end of the Damage Step.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "red dragon archfiend" }, race = "Dragon" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "It gains 1000 ATK.", "Your opponent cannot activate cards or effects.", "If it attacks a Defense Position monster, inflict piercing battle damage to your", "Any battle damage your opponent takes from that battle is doubled." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
    end,
  }
end)
