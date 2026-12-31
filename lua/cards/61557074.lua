-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61557074, "Palace of the Elemental Lords", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can add 1 \"Elementsaber\" monster from your Deck to your hand, but skip the Battle Phase of your next turn (even if this card leaves the field).",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elementsaber" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if an \"Elementsaber\" monster in your hand or field would send a card(s) from the hand to the GY to activate an effect, you can send that many \"Elementsaber\" monster(s) from your Deck to the GY, instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "elementsaber" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
