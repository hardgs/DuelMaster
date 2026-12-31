-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89355716, "The Weather Sunny Canvas", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "\"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n\u{25cf} You can banish this card, then target 1 monster you control (Quick Effect); Tribute that target, and if you do, Special Summon 1 \"The Weather\" monster from your hand or GY, but",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "the weather" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
