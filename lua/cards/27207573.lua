-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27207573, "Infestation Tool", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 \"Steelswarm\" monster from your Deck to the Graveyard to target 1 face-up \"Steelswarm\" monster you control; it gains 800 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "steelswarm" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "steelswarm" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
