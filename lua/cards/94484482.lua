-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94484482, "Slip Summon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when your opponent Summons a monster. Special Summon 1 Level 4 or lower monster from your hand in face-up Defense Position. Return it to the owner's hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
