-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1041278, "Branded Expulsion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Fusion Monster, then target 2 non-Fusion Monsters that are banished and/or in either GY; Special Summon both monsters, 1 on each field. If you Tributed a Fusion Monster that mentions \"Fallen of Albaz\" as material to activate this card, you can Special Summon both monsters to your field ins",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isFusion = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "both", filter = { kind = "monster", notFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
