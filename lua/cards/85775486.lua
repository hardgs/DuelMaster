-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85775486, "Reboot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle 1 \"Meklord\" monster from your hand into the Deck, then target 1 \"Meklord\" card in your Graveyard; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "meklord" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
