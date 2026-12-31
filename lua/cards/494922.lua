-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(494922, "Superheavy Samurai Warlord Susanowo", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you have no Spell/Trap Cards in your Graveyard: You can target 1 Spell/Trap Card in your opponent's Graveyard; Set it to your side of the field, but banish it when it leaves the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
