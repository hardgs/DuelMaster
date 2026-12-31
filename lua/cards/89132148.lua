-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89132148, "Photon Orbital", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can target 1 \"Photon\" or \"Galaxy\" monster you control; equip this monster from your hand or field to that target.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "photon", "galaxy" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 500 ATK, also it cannot be destroyed by battle.",
    stat = { atk = 500 },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this Equip Card to the GY; add 1 \"Photon\" or \"Galaxy\" monster from your Deck to your hand, except \"Photon Orbital\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "photon", "galaxy" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
