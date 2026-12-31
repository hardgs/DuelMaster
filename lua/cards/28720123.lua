-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28720123, "Dinomight Powerload, the Dracoslayer", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Dracoslayer\" or \"Dinomist\" card in your other Pendulum Zone; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "dracoslayer", "dinomist" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Dinomist\" card.)\nIf this card is Tributed: You can add 1 face-up \"Dracoslayer\" or \"Dinomist\" Pendulum Monster from your Extra Deck to your hand, except \"Dinomight Powerload, the Dracoslayer\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "dracoslayer", "dinomist" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
