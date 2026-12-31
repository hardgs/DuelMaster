-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73714736, "Flame Swordsrealm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent cannot activate cards or effects when you Normal Summon a FIRE Warrior monster.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 monster from your hand or face-up field to the GY; Special Summon 1 \"Flame Swordsman\" from your Extra Deck. (This is treated as a Fusion Summon.) Once per turn, when a monster declares an attack: You can target 1 Warrior monster you control; until the end of this turn, ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "flame swordsman" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
