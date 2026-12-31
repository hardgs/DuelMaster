-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3285551, "Rite of Aramesir", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no \"Adventurer Token\": Special Summon 1 \"Adventurer Token\" (Fairy/EARTH/Level 4/ATK 2000/DEF 2000), then if you do not control \"Fateful Adventure\", you can place 1 \"Fateful Adventure\" from your Deck face-up in your Spell & Trap Zone. You cannot activate the effects of monsters on the ",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Adventurer", atk = 0, def = 0, level = 4, attribute = "EARTH" })
    end,
  }
end)
