-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42410161, "Angelechy Shatranga", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 monster your opponent controls; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is placed in the Spell & Trap Zone as a Continuous Spell: You can add 1 \"Angelechy\" Trap from your Deck or GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "angelechy" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
