-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43047672, "Raidraptor - Final Fortress Falcon", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card has a \"Raidraptor\" Xyz Monster as Xyz Material, it is unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; return all your banished \"Raidraptor\" monsters to your GY.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "Up to twice per turn, when this attacking card destroys a monster by battle: You can banish 1 \"Raidraptor\" Xyz Monster from your GY; this card can attack again in a row.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "raidraptor" }, kind = "monster", isXyz = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
