-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81983656, "Blackwing Tamer - Obsidian Hawk Joe", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Level 5 or higher Winged Beast-Type monster in your Graveyard; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Winged Beast", kind = "monster", levelMin = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect that targets only this card, or when your opponent targets this card for an attack: You can target 1 other \"Blackwing\" monster you control that would be an appropriate target; that card/effect/attack now targets the new target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "blackwing" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
