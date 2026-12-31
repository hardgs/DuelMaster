-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29280200, "Vanquish Soul Dr. Mad Love", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Vanquish Soul\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} DARK: 1 face-up monster your opponent controls loses 500 ATK/DEF.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "DARK & EARTH: Return the 1 monster with the lowest DEF on the field to the hand " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
