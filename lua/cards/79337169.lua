-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79337169, "Gauntlet Warrior", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Tribute this card; each Warrior-Type monster you currently control gains 500 ATK and DEF, until the end of the next Damage Step that monster attacks or is attacked.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
