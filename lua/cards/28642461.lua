-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28642461, "K9-66a Jokul", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card and 1 other Level 5 monster in your hand; Special Summon both, but they cannot be used as material for the Xyz Summon of a LIGHT monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can add 1 non-Aqua \"K9\" monster from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "k9" }, race = "Aqua", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
