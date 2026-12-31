-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53315891, "Timaeus the Knight of Destiny", function(c)
  c:continuous{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle: You can Special Summon 3 \"Legendary Knight\" monsters from your hand, Deck, and/or Graveyard, ignoring their Summoning conditions.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "legendary knight" }, kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
