-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89932017, "One-Way Synchro", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Take 1 Level 1 Tuner from your Deck or GY, and either add it to your hand or Special Summon it. If you control \"Junk Warrior\" or a monster that mentions it, and this card is in your GY: You can Set this card, but banish it when it leaves the field.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
