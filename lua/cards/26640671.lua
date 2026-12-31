-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26640671, "Spiders' Lair", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card remains on the field, any opponent's monster that battles with one of those monsters is changed to Defense Position at the end of the Battle Phase, and cannot change its battle position while this card is on the field.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
