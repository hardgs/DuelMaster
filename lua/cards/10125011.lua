-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10125011, "Constellar Tellarknights", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can Special Summon 1 \"tellarknight\" or \"Constellar\" monster from your hand or GY. You can target 1 \"tellarknight\" or \"Constellar\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"tellarknight\" or \"Constellar\" Xyz Monster with a different Rank, by usin",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "tellarknight", "constellar" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
