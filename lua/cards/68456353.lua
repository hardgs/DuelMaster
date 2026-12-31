-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68456353, "Exterio's Fang", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "Activate only if you control a face-up \"Naturia\" monster and have at least 1 card in your hand. Negate the activation of an opponent's Spell/Trap Card and destroy it. Then, send 1 card from your hand to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
