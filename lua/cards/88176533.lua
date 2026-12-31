-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88176533, "Devotee of Nephthys", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with \"Rebirth of Nephthys\". You can only use each of the following effects of \"Devotee of Nephthys\" once per turn.\n\u{25cf} If this card is Ritual Summoned: You can activate this effect; Special Summon 1 \"Nephthys\" monster from your Deck, also during the End Phase of this tu",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nephthys" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "nephthys" } }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
