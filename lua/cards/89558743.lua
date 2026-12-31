-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89558743, "Small World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 monster in your hand, choose 1 monster from your Deck that has exactly 1 of the same Type, Attribute, Level, ATK or DEF, and banish the revealed monster from your hand face-down. Then add, from the Deck to your hand, 1 monster that has exactly 1 of the same Type, Attribute, Level, ATK or DE",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
