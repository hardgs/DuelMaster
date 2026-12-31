-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29053656, "Crimson Dragon Quetzalcoatl", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can Special Summon as many Dragon Synchro Monsters from your GY as possible, also you cannot Special Summon for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Dragon", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a monster effect (Quick Effect): You can return 1 other Dragon Synchro Monster you control to the Extra Deck, and if you do, negate that activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Dragon", kind = "monster", isSynchro = true, excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
