-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36737092, "Synchro Change", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Remove from play 1 face-up Synchro Monster you control. Special Summon 1 Synchro Monster from your Extra Deck whose Level is the same as the removed monster's. Its effect(s) is negated.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
