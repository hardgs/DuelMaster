-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66165755, "Genex Ally Axel", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can discard 1 card to select 1 Level 4 or lower Machine-Type monster from your Graveyard, and Special Summon it. The ATK of that monster is doubled until the End Phase, but it cannot attack your opponent directly. Remove that monster from play during your End Phase.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { race = "Machine", kind = "monster", levelMax = 4 } })
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
