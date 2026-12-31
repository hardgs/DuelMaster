-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64230128, "Zaralaam the Dark Palace", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you control a monster equipped with \"Dunnell, the Noble Arms of Light\", your opponent cannot activate cards or effects during the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your \"Adventurer Token\" destroys an opponent's monster by battle: You can inflict damage to your opponent equal to that destroyed monster's original ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if the previous effect was activated this turn: You can add 1 Field Spell that mentions \"Adventurer Token\" from your Deck or GY to your hand, except \"Zaralaam the Dark Palace\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "adventurer token" }, kind = "spell", isFieldSpell = true, isToken = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
