-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34496660, "Superheavy Samurai Wagon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned: You can change its battle position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no Spells/Traps in your GY: You can change this face-up Defense Position card you control to Attack Position, and if you do, add 1 \"Superheavy Samurai Soul\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "superheavy samurai soul" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
