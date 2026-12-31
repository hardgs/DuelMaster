-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73665146, "Silent Magician LV4", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Spell Counter on it.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" } }, g) end },
  }
  c:ignition{
    range = { "hand" },
    description = "During the Standby Phase of your next turn after the 5th Spell Counter is placed on this card: You can send this face-up card with 5 Spell Counters on it to the Graveyard; Special Summon 1 \"Silent Magician LV8\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "silent magician lv8" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
