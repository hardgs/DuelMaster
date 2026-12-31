-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26931058, "Formation Union", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select and activate 1 of the following effects: \u{25cf} Equip 1 Union Monster on your side of the field to an appropriate monster on your side of the field as an Equip Spell Card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Unequip 1 of your equipped Union Monsters and Special Summon it to your side of " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
