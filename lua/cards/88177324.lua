-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88177324, "Number 107: Galaxy-Eyes Tachyon Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once per Battle Phase, at the start of your Battle Phase: You can detach 1 material from this card; all other face-up monsters currently on the field have their effects negated, also their ATK/DEF become their original ATK/DEF, and if you do any of these, during the Battle Phase this turn, each time",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
