-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16135253, "Agido", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard as a result of battle, roll a six-sided die.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can Special Summon 1 Fairy-Type monster from your Graveyard whose Level is equal to the number rolled.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(If the result is 6, you can Special Summon a Level 6 or higher monster.)",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
