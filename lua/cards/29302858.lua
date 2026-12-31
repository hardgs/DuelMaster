-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29302858, "Vanquish Soul Razen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 non-Warrior \"Vanquish Soul\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} FIRE: This card cannot be destroyed by card effects this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "FIRE & DARK: Destroy all other monsters in this card's column." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
