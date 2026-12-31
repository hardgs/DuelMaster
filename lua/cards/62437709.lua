-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62437709, "Alien Grey", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Place 1 A-Counter on 1 face-up monster on your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(If a monster with an A-Counter battles an \"Alien\" monster, it loses 300 ATK and DEF for each A-Counter during damage calculation only.) After this card has been flipped face-up, when it is destroyed by battle and sent to the Graveyard, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
