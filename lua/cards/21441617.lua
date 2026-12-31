-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21441617, "Orcust Cymbal Skeleton", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 \"Orcust\" monster in your GY, except \"Orcust Cymbal Skeleton\"; Special Summon it, also you cannot Special Summon monsters for the rest of this turn, except DARK monsters.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "orcust", "orcust cymbal skeleton" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
