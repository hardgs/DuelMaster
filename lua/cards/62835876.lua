-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62835876, "Good & Evil in the Burning Abyss", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card is used to Ritual Summon \"Malacoda, Netherlord of the Burning Abyss\". You must also Tribute monsters from your hand or field whose total Levels equal 6 or more.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "hand", "deck" }, filter = { names = { "malacoda, netherlord of the burning abyss" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard and send 1 \"Burning Abyss\" monster from your hand to the Graveyard; add 1 \"Burning Abyss\" card from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "burning abyss" }, kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "burning abyss" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
