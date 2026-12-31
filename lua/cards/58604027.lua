-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58604027, "The Legendary Exodia Incarnate", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each \"Forbidden One\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "forbidden one" }, kind = "monster" } }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Add 1 \"Forbidden One\" monster from your Graveyard to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "forbidden one" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can reveal any number of \"Forbidden One\" monsters in your hand, and if you do, draw 1 card for each.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
