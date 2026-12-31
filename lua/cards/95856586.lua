-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95856586, "Zexal Field", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects in response to the activation of your cards and effects that target an Xyz Monster you control. During your Draw Phase, before you draw: You can place 1 \"Shining Draw\" from your Deck on top of your Deck. If an Xyz Monster(s) is Special Summoned to your ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
