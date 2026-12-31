-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46898368, "Burning Draw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Salamangreat\" card.)\nIf your opponent controls more cards than you do: Target 1 Link Monster your opponent controls; draw cards equal to its Link Rating. You cannot Normal or Special Summon monsters the turn you activate this card, except FIRE monsters.",
    condition = function(g) return (#g:monsters(g.opponent) + #g:spellTraps(g.opponent)) > (#g:monsters(g.player) + #g:spellTraps(g.player)) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
