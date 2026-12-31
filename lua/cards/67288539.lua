-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67288539, "Borrelcode Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by card effects while a Link Monster points to it.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card that was Link Summoned using 3 monsters as material battles an opponent's monster: You can destroy all monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; banish 1 DARK monster with 3000 or more ATK from the field, and if you do, Special Summon 1 \"Topologic\" monster from your Extra Deck or GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "DARK", kind = "monster", atkMin = 3000 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "topologic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
