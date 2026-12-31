-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55553602, "Performapal Dramatic Theater", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Monsters you control gain 200 ATK for each monster you control with a different Type.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control 4 \"Performapal\" monsters with different Types: You can Special Summon 1 \"Odd-Eyes\" monster from your hand, Deck, or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "odd-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
