-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81057455, "Kaiju Capture Mission", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if there are less than 3 Kaiju Counters on this card: You can target 1 \"Kaiju\" monster on the field; change it to face-down Defense Position, then place 1 Kaiju Counter on this card (max. 3).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "kaiju" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
      kit.op(g, { op = "counter", mode = "add", kind = "Kaiju", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your possession is destroyed by an opponent's card and sent to your Graveyard: You can draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
