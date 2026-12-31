-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101404049, "Endless Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters you control with 4000 or more original ATK cannot be destroyed by card effects, also your opponent cannot target them with card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can add 1 card that mentions \"Endless Darkness\" from your Deck to your hand, except \"Endless Darkness\", then banish 1 card from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "endless darkness" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can add 1 Level 10 monster with 0 or 4000 ATK from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
