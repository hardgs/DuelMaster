-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70105073, "Ritual of the Matador", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card can be used to Ritual Summon \"Matador Archfiend\". You must also Tribute monsters from your hand or field whose total Levels equal 6 or more.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 non-Ritual \"Archfiend\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "archfiend" }, kind = "monster", notRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
