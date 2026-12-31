-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73121813, "Tenyi Spirit - Mula Adhara", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned and 2 or more Wyrm monsters are in your GY and/or banishment: You can add 1 Field Spell from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While a non-Effect Monster is face-up on the field, this card gains these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
