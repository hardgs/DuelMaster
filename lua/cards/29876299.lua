-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29876299, "Megalith Anastasis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; add 2 \"Megalith\" monsters (1 Level 4 or lower and 1 Level 8 or higher) from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "megalith" }, kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you Ritual Summon a \"Megalith\" monster (except during the Damage Step): You can activate 1 of these effects (but you can only use each of these effects of \"Megalith Anastasis\" once per turn); \u{25cf} Draw 2 cards, then discard 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tribute 1 monster your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
