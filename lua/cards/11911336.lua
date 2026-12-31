-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11911336, "Spellbook of the Grand Circle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 4 \"Charmer\" monsters with different Attributes from your Deck, GY, and/or banishment to your hand, then shuffle 2 cards from your hand into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 2, max = 2 } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Fusion Summon 1 Fusion Monster from your Extra Deck, using \"Charmer\" or \"Familiar-Possessed\" monsters from your hand or field, also your opponent cannot activate cards or effects when a monster is Fusion Summoned this way.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "opponent", where = { "hand", "monster" }, filter = { names = { "charmer", "familiar-possessed" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
