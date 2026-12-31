-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63806265, "Rainbow Gravity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you have 7 \"Crystal Beast\" cards with different names on the field or in your Graveyard: Special Summon 1 \"Ultimate Crystal\" monster from your Deck or Graveyard, ignoring the Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "ultimate crystal" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
