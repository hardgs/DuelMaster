-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5772618, "Hi-Speedroid Kitedrake", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can activate 1 of these effects; \u{25cf} Destroy all other cards on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate the effects of all face-up cards your opponent currently controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your possession is sent to your GY by an opponent's card: You can add 1 \"Speedroid\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "speedroid" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
