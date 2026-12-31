-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91228233, "Forest of Lost Flowers", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your \"Adventurer Token\" destroys a monster by battle: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if the previous effect was activated this turn: You can add 1 Field Spell that mentions \"Adventurer Token\" from your Deck or GY to your hand, except \"Forest of Lost Flowers\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "adventurer token" }, kind = "spell", isFieldSpell = true, isToken = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
