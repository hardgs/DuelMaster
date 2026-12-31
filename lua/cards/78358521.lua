-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78358521, "Constellar Sombre", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Constellar\" monster from your Graveyard, then target 1 \"Constellar\" monster in your Graveyard; add that target to your hand, also, this card gains the following effect.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "constellar" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "constellar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
