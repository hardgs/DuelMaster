-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78420796, "Dinomorphia Frenzy", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase: Pay half your LP; Fusion Summon 1 \"Dinomorphia\" Fusion Monster from your Extra Deck, using only 1 monster from your Deck and 1 monster from your Extra Deck as Fusion Material. When your opponent activates a card or effect, while your LP are 2000 or less: You can ba",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "dinomorphia" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
