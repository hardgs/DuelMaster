-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82738008, "Branded in Red", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Despia\" monster or \"Fallen of Albaz\" in your GY; add it to your hand, then you can apply the following effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "despia", "fallen of albaz" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 Level 8 or higher Fusion Monster from your Extra Deck, by banish" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", levelMin = 8, isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
