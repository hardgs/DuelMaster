-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72330894, "Simorgh, Bird of Sovereignty", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card or a Winged Beast monster(s) this card points to with card effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card would be destroyed by battle, you can destroy 1 other \"Simorgh\" card you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "simorgh" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase: You can Special Summon 1 Winged Beast monster from your hand or Deck, with a Level equal to or lower than the total number of unused Spell & Trap Zones on the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Winged Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
