-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6560411, "Bramble Rose Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent activates a monster effect, inflict 600 damage to your opponent, and if you do, all monsters your opponent currently controls lose 600 ATK.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During the Main Phase (Quick Effect): You can Tribute this card; Special Summon 1 \"Black Rose Dragon\" from your Extra Deck (this is treated as a Synchro Summon).",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "black rose dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; Special Summon 1 Level 4 or lower Plant Tuner from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Plant", kind = "monster", levelMax = 4, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
