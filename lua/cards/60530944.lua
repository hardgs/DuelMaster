-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60530944, "Battle of the Elements", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while all monsters on the field are face-up. Both players send monsters they control to the Graveyard so that they each control only 1 Attribute.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
