-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72291412, "D/D Necro Slime", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your Graveyard: You can Fusion Summon 1 \"D/D/D\" Fusion Monster from your Extra Deck, by banishing Fusion Materials listed on it from your Graveyard, including this card.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d/d" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
