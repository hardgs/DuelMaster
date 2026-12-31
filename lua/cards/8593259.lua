-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8593259, "Elemental HERO Clay Guardian", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is not treated as a \"Guardian\" card.)\nIf this card is Special Summoned: You can Special Summon 1 \"Elemental HERO\" monster from your Deck, then if your opponent controls a card, you can inflict 400 damage to your opponent for each, also you cannot Special Summon from the Extra Deck for the",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Other \"Elemental HERO\" monsters you control cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "elemental hero" }, kind = "monster" }, t, g) end,
  }
end)
