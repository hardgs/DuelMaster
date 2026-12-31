-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16310544, "Mikanko Kagura", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card can be used to Ritual Summon any \"Mikanko\" Ritual Monster. You must also Tribute monsters from your hand or field whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon. Then you can apply the following effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy cards your opponent controls up to the number of Equip Spells with diffe" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      end
    end,
  }
end)
