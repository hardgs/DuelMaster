-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21249921, "Dragunity Knight - Vajrayana", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can target 1 Level 3 or lower Dragon \"Dragunity\" monster in your GY; equip that target to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dragunity" }, race = "Dragon", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 Equip Card equipped to this card to the GY; double this card's ATK until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
end)
