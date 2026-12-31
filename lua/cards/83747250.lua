-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83747250, "Twilight Cloth", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster you control; banish any number of \"Lightsworn\" monsters from your GY, and if you do, that monster gains 200 ATK and DEF for each monster banished by this effect, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "lightsworn" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card is sent from the Deck to the GY by a \"Lightsworn\" monster's effect: You can activate this effect; this turn, \"Lightsworn\" monsters you control cannot be destroyed by battle or card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "lightsworn" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "lightsworn" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
