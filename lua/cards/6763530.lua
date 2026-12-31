-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6763530, "Branded Banishment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Despia\" monster or 1 Level 8 or higher Fusion Monster in your GY; Special Summon it, then you can apply this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "despia" }, kind = "monster", levelMin = 8, isFusion = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 Level 8 or higher Fusion Monster from your Extra Deck, by banish" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", levelMin = 8, isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
