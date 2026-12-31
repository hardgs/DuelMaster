-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79206750, "Abyss-scorn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Mermail\" monster you control; it gains 1000 ATK until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "mermail" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this Set card is sent to the Graveyard: Target 1 monster your opponent controls; send that target to the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
