-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47778083, "Bone Temple Block", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card. Special Summon 1 Level 4 or lower monster from your opponent's Graveyard to your side of the field, and your opponent Special Summons 1 Level 4 or lower monster from your Graveyard to your opponent's side of the field. Those monsters are destroyed during the End Phase of the next tur",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "grave", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
