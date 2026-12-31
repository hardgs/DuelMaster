-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19954877, "Deep Forest of the Winter Raven", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Winter Raven\" monster from your Deck to your hand. \"Winter Raven\" Monster Cards you control cannot be destroyed by card effects.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "winter raven" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can Set 1 \"Winter Raven\" Trap from your Deck or GY.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "winter raven" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
