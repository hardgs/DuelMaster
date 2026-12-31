-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44094981, "Earthbound Servant Geo Gryphon", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon 1 \"Earthbound\" monster from your GY in Defense Position, except \"Earthbound Servant Geo Gryphon\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion or Synchro Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "earthbound" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can destroy 1 card on the field, then inflict 300 damage to your opponent for each \"Earthbound\" monster with a different name in your field and GY.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
