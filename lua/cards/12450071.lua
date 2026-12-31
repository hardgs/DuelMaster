-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12450071, "Proxy F Magician", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your field as Fusion Material.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Fusion Monster(s) is Fusion Summoned to a zone(s) this card points to: You can Special Summon 1 monster with 1000 or less ATK from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
