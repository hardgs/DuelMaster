-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3841104, "Stratiae the Stratasmasher Dino", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can make this card gain ATK equal to half the combined original ATK of the Dinosaur monsters used as Link Material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Fusion Summon 1 Dinosaur Fusion Monster from your Extra Deck, by banishing its materials from your field or GY, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Dinosaur monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Dinosaur", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "extra", "deck", "grave", "monster" }, filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
