-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5786513, "Turn Silence", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up monster you control; increase its Level by 3, also if you activated this card in response to your opponent's monster effect activation, while you control \"Shining Sarcophagus\" and a monster that mentions it, negate that opponent's effect. During damage calculation, if your monster t",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 3, dur = "end_turn" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
