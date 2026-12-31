-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5530780, "Exosister Gibrine", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "If you control this card that was Xyz Summoned this turn by using an \"Exosister\" monster as material (Quick Effect): You can target 1 Effect Monster your opponent controls; negate its effects until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; for the rest of this turn, all Xyz Monsters you control will gain 800 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
