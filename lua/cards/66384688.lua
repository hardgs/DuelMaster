-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66384688, "Majespecter Orthrus - Nue", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can add up to 2 face-up \"Majespecter\" Pendulum Monsters from your Extra Deck to your hand, then you can add up to 2 \"Majespecter\" Pendulum Monsters with different names from your Deck to your face-up Extra Deck, also you cannot Special Summon from the Extra Deck fo",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "majespecter" }, kind = "monster", faceUp = true }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
