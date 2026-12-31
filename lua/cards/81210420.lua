-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81210420, "Magical Hats", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your opponent's Battle Phase: Choose 2 Spell/Trap Cards from your Deck and 1 monster in your Main Monster Zone. Special Summon them as Normal Monsters (ATK 0/DEF 0) in face-down Defense Position, Set the chosen monster if it is face-up, and shuffle them on the field. The 2 cards chosen from y",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
