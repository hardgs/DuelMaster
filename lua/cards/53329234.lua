-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53329234, "Sinful Spoils of Slumber - Morrian", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 face-up Special Summoned monster on the field; change it to face-down Defense Position. If you control a Level 5 or higher Illusion monster, while this card is in your GY: You can Set this card, but banish it when it leaves the field.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Illusion", kind = "monster", levelMin = 5 } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
