-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14047624, "Laval Judgment Lord", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Laval\" monster from your Graveyard; inflict 1000 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
