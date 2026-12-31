-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30398342, "Yang Zing Creation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster(s) you control is destroyed by battle or card effect: You can Special Summon 1 \"Yang Zing\" monster from your Deck. You cannot Special Summon monsters from the Extra Deck, except Synchro Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yang zing" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
