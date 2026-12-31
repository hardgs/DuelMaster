-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36935434, "Byroad Sacrifice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only if a monster on your side of the field is destroyed by battle. Special Summon 1 \"Cyber Ogre\" from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "cyber ogre" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
