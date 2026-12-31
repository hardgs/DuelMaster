-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8316661, "Fabled Miztoji", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send this card from your hand to the GY, then target 1 non-Tuner \"Fabled\" monster you control; that monster is treated as a Tuner while face-up on the field.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "fabled" }, kind = "monster", nonTuner = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
