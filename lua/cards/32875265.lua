-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32875265, "Puppet Parade", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do: Special Summon \"Gimmick Puppet\" monsters with different names from your Deck, up to the difference, then, if your opponent's LP are at least 2000 higher than yours, you can Set 1 \"Rank-Up-Magic\" Normal Spell directly from your Deck. For the rest o",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gimmick puppet" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rank-up-magic" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
