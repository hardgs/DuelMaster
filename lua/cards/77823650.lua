-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77823650, "Rampant Wings of Atlantis", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send this card from your hand and 1 Spell/Trap or \"Umi\" from your hand or face-up field to the GY, then target 1 card your opponent controls; send it to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "If you control \"Atlantis, City of the Sea Dragon\": You can banish this card from your GY; Special Summon 1 Level 4 or lower Sea Serpent monster from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Sea Serpent", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
