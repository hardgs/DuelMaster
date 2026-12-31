-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83519853, "Ignoble Knight of High Laundsallyn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can equip 1 \"Noble Arms\" Equip Spell Card from your Deck to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card destroyed a monster by battle and sent it to the Graveyard: You can add 1 \"Noble Knight\" or \"Noble Arms\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "noble knight", "noble arms" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
