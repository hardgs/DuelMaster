-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32696942, "Big Belly Knight", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is detached from an Xyz Monster and sent to the Graveyard to activate that monster's effect: You can Special Summon 1 Level 3 or lower monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
