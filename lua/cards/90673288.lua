-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90673288, "Sky Striker Ace - Shizuku", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 100 ATK/DEF for each Spell in your GY.",
    stat = { atk = -100, def = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "spell" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card was Special Summoned this turn: You can add 1 \"Sky Striker\" Spell from your Deck to your hand, with a name different from the cards in your GY.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sky striker" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
