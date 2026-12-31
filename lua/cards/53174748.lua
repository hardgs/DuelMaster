-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53174748, "Mikanko Spiritwalk", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up monster your opponent controls; equip that face-up monster to 1 \"Mikanko\" monster you control as an Equip Spell, then if a Ritual Monster Card is on the field, you can inflict 500 damage to your opponent for each Equip Spell you control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 of your \"Mikanko\" monsters that is banished or in your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "banished", "hand" }, filter = { names = { "mikanko" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
