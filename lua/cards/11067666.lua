-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11067666, "White Wing Magician", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an activated card or effect resolves that targets a DARK Spellcaster-Type monster you control, negate that effect, then destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(This card is always treated as a \"Synchro Dragon\" card.)\nIf this Pendulum Summoned card is used for a Synchro Summon, banish it.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
