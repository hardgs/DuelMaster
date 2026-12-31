-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29343734, "Elemental HERO Electrum", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    mandatory = true,
    description = "When this card is Fusion Summoned: Shuffle all banished cards into the Deck(s).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each monster your opponent controls that shares an Attribute with this card.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
