-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69299029, "Treasures of the Kings", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can Set 1 \"Apophis\" Trap from your Deck. This card's name becomes \"Temple of the Kings\" while in the Field Zone.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "apophis" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you have 2 or more Set cards on your field, or a Trap in your GY: You can add 1 monster that mentions \"Temple of the Kings\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "temple of the kings" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
