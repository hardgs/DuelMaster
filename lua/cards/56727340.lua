-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56727340, "Superheavy Samurai Soulgaia Booster", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Superheavy Samurai\" monster you control; equip this card from your hand or field to that monster you control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave", "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no Spells/Traps in your GY and this card was equipped to a monster by this card's effect: You can Special Summon this equipped card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
