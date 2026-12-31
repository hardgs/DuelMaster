-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82119326, "Tails of the Fairy Tails", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 1000 ATK.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can Fusion Summon 1 Spellcaster Fusion Monster from your Extra Deck, using monsters from your hand, field, and/or \"Prince of Fairies\" your opponent controls as material.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Spellcaster", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "opponent", where = { "hand", "monster" }, filter = { names = { "prince of fairies" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
