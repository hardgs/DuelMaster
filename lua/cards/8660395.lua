-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8660395, "Ninaruru, the Magistus Glass Goddess", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can detach 1 material from this card, then target 1 Level 4 or higher Spellcaster monster in your GY; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Spellcaster", kind = "monster", levelMin = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "While this card is equipped to a monster: You can target 1 \"Magistus\" card in your Spell & Trap Zone and 1 Spell/Trap your opponent controls; destroy them.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { names = { "magistus" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
