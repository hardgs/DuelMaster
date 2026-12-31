-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75733063, "Meklord Army of Skiel", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each \"Meklord\" monster on the field, except this card.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { names = { "meklord" }, kind = "monster" } }, g) end },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 \"Meklord Army\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "meklord army" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
