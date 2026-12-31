-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8643186, "D/D Recruits", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do: Target any number of \"D/D\" monsters and/or \"Dark Contract\" cards in your Graveyard up to the difference; add those cards to your hand.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "d/d", "dark contract" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
