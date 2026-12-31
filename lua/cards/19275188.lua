-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19275188, "War Rock Generations", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase, if your opponent controls more monsters than you do: Special Summon 1 \"War Rock\" monster from your Deck, and if you activated this card during your opponent's turn, for the rest of this turn while you control the face-up Special Summoned monster, your opponent's monsters can",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "war rock" }, race = "Rock", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
