-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55749927, "Horn of Olifant", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Banish 1 Equip Spell you control or in your GY, then you can destroy 1 card on the field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 \"Roland\" monster you control, then Special Summon in Defense Position " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "roland" }, kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 3 } }, pos = "defense" })
      end
    end,
  }
end)
