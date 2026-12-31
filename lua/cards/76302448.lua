-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76302448, "Arcana Spread", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Toss a coin and apply this effect. If \"Light Barrier\" is in your Field Zone, you can choose the effect instead.\n\u{25cf} Heads: Special Summon 1 Level 4 or lower \"Arcana Force\" monster from your Deck.\n\u{25cf} Tails: Special Summon 1 monster that has a coin tossing effect from your GY.\nYou can banish this card fr",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "arcana force" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
