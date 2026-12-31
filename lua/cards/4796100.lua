-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4796100, "Chimera the Flying Mythical Beast", function(c)
  c:ignition{
    range = { "grave" },
    description = "(This card is always treated as a \"Phantom Beast\" card.)\nWhen this card is destroyed: You can target 1 \"Berfomet\" or 1 \"Gazelle the King of Mythical Beasts\" in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "berfomet", "gazelle the king of mythical beasts" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
