-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77522571, "Frightfur Meister", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 Level 4 or lower \"Frightfur\", \"Fluffal\", or \"Edge Imp\" monster; Special Summon from your Deck, 1 Fiend monster with the same Level, but with a different name.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon 1 Level 4 or lower \"Frightfur\", \"Fluffal\", or \"Edge Imp\" monster from your Deck, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Fusion Monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "frightfur", "fluffal", "edge imp" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 2 or more Fiend monsters; Special Summon 1 \"Frightfur\" Fusion Monster from your Extra Deck, whose Level equals the combined original Levels of those monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { race = "Fiend", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "frightfur" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
