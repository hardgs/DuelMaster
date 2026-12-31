-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14301396, "Heroic Champion - Magnum Excalibur", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles an opponent's monster, during damage calculation: You can detach 2 materials from this card; double this card's ATK during damage calculation only.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase (Quick Effect): You can target 1 other face-up monster you control; equip this card you control to it as an Equip Spell that gives it 2000 ATK/DEF.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; shuffle 3 Warrior monsters from your GY into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Warrior", kind = "monster" }, n = { min = 3, max = 3 } }, pos = "shuffle" })
    end,
  }
end)
