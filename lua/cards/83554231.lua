-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83554231, "Salamangreat Recureance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 2 \"Salamangreat\" monsters in your GY with different names; add them to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "salamangreat" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card is destroyed by card effect and sent to the GY: You can add 1 \"Salamangreat\" Spell/Trap from your Deck to your hand, except \"Salamangreat Recureance\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "salamangreat" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
