-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26304459, "Ancient Flamvell Deity", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "When this card is Synchro Summoned, remove from play cards from your opponent's Graveyard up to the number of cards in their hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each card removed from play by this effect.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
