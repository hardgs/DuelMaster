-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90576781, "Reptilianne Poison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if you control a face-up \"Reptilianne\" monster. Change 1 Defense Position monster your opponent controls to face-up Attack Position and reduce its ATK to 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
