-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2507443, "Prima Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Activate 1 of these effects; \u{25cf} Tribute 1 EARTH Warrior monster, and if you do, Special Summon 1 LIGHT Warrior monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Warrior", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Warrior", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can banish this card from your GY; add 1 Warrior or Fairy \"Cyber\" monster from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cyber" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
