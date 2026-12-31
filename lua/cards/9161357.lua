-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9161357, "Number 6: Chronomaly Atlandis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "When this card is Xyz Summoned: You can target 1 \"Number\" monster in your Graveyard; equip that target to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "number" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
