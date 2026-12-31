-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89707961, "Pharaonic Guardian Sphinx", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flip_summoned",
    mandatory = true,
    description = "If this card is Flip Summoned: Shuffle all monsters your opponent controls into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this card in its owner's control is destroyed by an opponent's card: You can Special Summon 1 Level 5 Rock monster from your hand or Deck in face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Rock", kind = "monster", level = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
