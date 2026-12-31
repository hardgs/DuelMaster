-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20212491, "Stray Purrely Street", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a face-up \"Purrely\" Xyz Monster(s) you control leaves the field because of an opponent's card: Special Summon 1 Level 1 \"Purrely\" monster from your Deck or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "purrely" }, kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: You can target 1 \"Purrely\" Xyz Monster on the field; attach 1 \"Purrely\" Quick-Play Spell from your Deck or GY to that monster as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "purrely" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
