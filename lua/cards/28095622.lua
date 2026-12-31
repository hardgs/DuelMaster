-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28095622, "Ghostrick Yoko", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; Special Summon 1 \"Ghostrick\" monster from your Deck, also you cannot Special Summon for the rest of this turn, except DARK monsters.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ghostrick" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
