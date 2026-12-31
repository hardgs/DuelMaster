-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67381587, "Black Cat-astrophe", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard, then target 2 face-up monsters on the field, including at least 1 \"Prediction Princess\" monster; change them to face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "prediction princess" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
