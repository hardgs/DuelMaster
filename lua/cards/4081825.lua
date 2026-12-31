-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4081825, "Chaos Infinity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change as many Defense Position monsters on the field as possible to face-up Attack Position, then Special Summon 1 \"Meklord\" monster from your Deck or Graveyard, but its effects are negated, also it is destroyed during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "meklord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
