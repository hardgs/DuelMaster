-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62878208, "Equip Shot", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during the Battle Phase. Select 1 Equip Card equipped to a face-up Attack Position monster you control, and select 1 face-up Attack Position monster your opponent controls. Equip that monster with the selected Equip Card. Then, conduct battle between your previously equipped monster an",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
