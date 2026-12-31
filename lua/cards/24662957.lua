-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24662957, "Fiendish Golem", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster on the field with 2000 or more ATK; banish it (until the End Phase of the next turn), then if you activated this card while you controlled \"Red Dragon Archfiend\" or a Synchro Monster that mentions it, you can Set 1 \"Fiendish Chain\" directly from your Deck or GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", atkMin = 2000 } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fiendish chain" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
