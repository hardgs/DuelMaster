-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51849216, "Dragunity Oubliette", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a Spell/Trap Card while you control a \"Dragunity\" Synchro Monster: Negate the activation, and if you do, banish that card, then if you control a Level 10 \"Dragunity\" monster, you can have 1 \"Dragunity\" monster you control gain 100 ATK for each face-up card that is curren",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dragunity" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
