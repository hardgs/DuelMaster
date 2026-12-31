-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19181420, "Mementotlan Twin Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned: You can destroy 1 \"Memento\" monster in your hand or face-up field, and if you do, add up to 2 \"Memento\" monsters with different names from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "memento" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "memento" }, kind = "monster" }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this Fusion Summoned card is destroyed: You can Special Summon 1 Level 6 or lower \"Memento\" monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "memento" }, kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
