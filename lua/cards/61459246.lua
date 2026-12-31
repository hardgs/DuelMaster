-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61459246, "Dream Mirror Oneiromancy", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When your opponent activates a Spell/Trap Card while a \"Dream Mirror of Joy\" is ", "When your opponent would Special Summon monster(s) while a \"Dream Mirror of Terr" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dream mirror of terror" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
