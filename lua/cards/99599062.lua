-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99599062, "Earthbound Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 DARK Fusion Monster from your Extra Deck, using monsters from your hand or field as material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { attribute = "DARK", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if a card is in a Field Zone: You can banish this card from your GY; Special Summon 1 \"Earthbound\" monster from your hand or GY, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion or Synchro Monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "earthbound" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
