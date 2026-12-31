-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54092240, "Celestial Apparatus Tesea", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Adventurer Token\": You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 card in your hand that mentions an \"Adventurer Token\"; add 1 Spell that mentions an \"Adventurer Token\" from your Deck to your hand, except a Normal Spell.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "adventurer token" }, kind = "spell", isToken = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
