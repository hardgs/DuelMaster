-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85138716, "Rescue Rabbit", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this face-up card you control; Special Summon 2 Level 4 or lower Normal Monsters with the same name from your Deck, but destroy them during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
