-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(770365, "Empress of Prophecy", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Xyz Material attached to a monster you control.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { kind = "monster", isXyz = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; shuffle your Deck, then excavate the top 5 cards of your Deck, destroy monsters on the field up to the number of \"Spellbook\" cards excavated, also, after that, place the excavated cards on the top of the Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "spellbook" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
